From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmidump: init at 0-unstable-2026-03-13
Date: Wed, 23 Jul 2025 19:28:22 +0000
Message-ID: <427818.rc2226457962@nixpkgs.nixlore.dev>
In-Reply-To: <427818.patch.52f4046c1377@nixpkgs.nixlore.dev>
References: <427818@nixpkgs.nixlore.dev> <427818.patch.52f4046c1377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427818#discussion_r2226457962
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmidump/package.nix b/pkgs/by-name/wm/wmidump/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "wmidump";
> +  # Since the project does not specify a version,
> +  # so we'll use the commit number as one.
> +  version = "17";

good idea, but in this case the correct protocol is to do version number 0, unstable and then add the date of the last commit, in this case 2021-10-11.
```suggestion
  version = "0-unstable-2021-10-11";
```
