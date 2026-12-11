From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z: init at 1.12
Date: Fri, 11 Dec 2026 09:20:55 +0000
Message-ID: <597161.rc4885697252@nixpkgs.nixlore.dev>
In-Reply-To: <597161.patch.985d8193b45d@nixpkgs.nixlore.dev>
References: <597161@nixpkgs.nixlore.dev> <597161.patch.985d8193b45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597161#discussion_r4885697252
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z/z/package.nix b/pkgs/by-name/z/z/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Jump to frequently and recently used directories";
> +    longDescription = ''
> +      z tracks the directories you use the most and lets you jum to them

nit: 
```suggestion
      z tracks the directories you use the most and lets you jump to them
```
