From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] z-library: init at 2.4.3
Date: Sat, 26 Jul 2025 19:47:52 +0000
Message-ID: <428181.rc2233229488@nixpkgs.nixlore.dev>
In-Reply-To: <428181.patch.2773ad079c78@nixpkgs.nixlore.dev>
References: <428181@nixpkgs.nixlore.dev> <428181.patch.2773ad079c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428181#discussion_r2233229488
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library/package.nix b/pkgs/by-name/z-/z-library/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  dpkg,
> +  cups,
> +  autoPatchelfHook,
> +  stdenv,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "z-library";
> +  version = "2.4.3-unstable-2025-07-26";

The `-unstable-...` suffix is [meant for software that is built from latest sources](https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning) instead of using a point release.
```suggestion
  version = "2.4.3";
```
