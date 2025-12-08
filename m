From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Mon, 08 Dec 2025 19:16:25 +0000
Message-ID: <463497.rc2599825858@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2599825858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/farmhash/package.nix b/pkgs/by-name/fa/farmhash/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchpatch,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "farmhash";
> +  version = "1.1-${lib.substring 0 8 src.rev}";

```suggestion
  version = "1.1-unstable-2025-99-99";
```
Please fill in the correct date for the standard unstable format.
