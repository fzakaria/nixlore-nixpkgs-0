From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geary: 46.0 -> 46.0-unstable-2026-05-30
Date: Thu, 22 Jan 2026 13:42:15 +0000
Message-ID: <431981.rc2716973863@nixpkgs.nixlore.dev>
In-Reply-To: <431981.patch.6a3ef694b94c@nixpkgs.nixlore.dev>
References: <431981@nixpkgs.nixlore.dev> <431981.patch.6a3ef694b94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431981#discussion_r2716973863
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
> @@ -43,15 +42,22 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "geary";
> -  version = "46.0";
> -
> -  src = fetchurl {
> -    url = "mirror://gnome/sources/geary/${lib.versions.major version}/geary-${version}.tar.xz";
> -    hash = "sha256-r60VEwKBfd8Ji15BbnrH8tXupWejuAu5C9PGKv0TuaE=";
> +  version = "0-unstable-2025-07-17";

```suggestion
  version = "46.0-unstable-2025-07-17";
```
