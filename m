From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Mon, 19 Oct 2026 21:07:14 +0000
Message-ID: <519608.rc4318877576@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.f3b0b1dde682@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.f3b0b1dde682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4318877576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkmerge-cli/package.nix b/pkgs/by-name/vp/vpkmerge-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mainProgram = "vpkmerge";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +  };
> +
> +  __structuredAttrs = true;

```suggestion
```
