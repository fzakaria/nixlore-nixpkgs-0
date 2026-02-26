From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybox: 0.2.2 -> 0.2.2-unstable-2026-01-03
Date: Thu, 26 Feb 2026 23:19:46 +0000
Message-ID: <487849.rc2861773138@nixpkgs.nixlore.dev>
In-Reply-To: <487849.patch.0c47ed8c63ba@nixpkgs.nixlore.dev>
References: <487849@nixpkgs.nixlore.dev> <487849.patch.0c47ed8c63ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487849#discussion_r2861773138
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybox/package.nix b/pkgs/by-name/wa/waybox/package.nix
> @@ -17,20 +17,24 @@
> [...]
> -  wlroots_0_17,
> +  wlroots_0_19,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "waybox";
> -  version = "0.2.2";
> +  version = "0.2.2-unstable-2026-01-03";

```suggestion
  version = "0.2.2-unstable-2026-01-03"; # To remove dependency on wlroots_0_17, switch to stable in next release
```
