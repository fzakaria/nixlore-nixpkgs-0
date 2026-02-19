From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stb: 0-unstable-2023-01-29 -> 0-unstable-2025-10-26
Date: Thu, 19 Feb 2026 00:23:10 +0000
Message-ID: <491159.rc2825063733@nixpkgs.nixlore.dev>
In-Reply-To: <491159.patch.3bb33b543254@nixpkgs.nixlore.dev>
References: <491159@nixpkgs.nixlore.dev> <491159.patch.3bb33b543254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491159#discussion_r2825063733
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stb_2023/package.nix b/pkgs/by-name/st/stb_2023/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  copyPkgconfigItems,
> +  makePkgconfigItem,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "stb_2023";

```suggestion
  pname = "stb";
```
