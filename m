From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/waydroid-script: init
Date: Sun, 27 Jul 2025 15:21:45 +0000
Message-ID: <428862.rc2234028744@nixpkgs.nixlore.dev>
In-Reply-To: <428862.patch.2061ae346971@nixpkgs.nixlore.dev>
References: <428862@nixpkgs.nixlore.dev> <428862.patch.2061ae346971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428862#discussion_r2234028744
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-script/package.nix b/pkgs/by-name/wa/waydroid-script/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      ps:
> +      (with ps; [
> +        tqdm
> +        requests
> +        inquirerpy
> +      ])
> +    ))
> +    waydroid

```suggestion
```
It's not used by Make or patchShebangs, no need to add it here
