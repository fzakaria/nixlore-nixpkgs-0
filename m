From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:20:18 +0000
Message-ID: <451098.rc2423401237@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.392900bf7624@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.392900bf7624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423401237
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pingus/package.nix b/pkgs/by-name/pi/pingus/package.nix
> @@ -1,55 +1,87 @@
> [...]
> -  version = "unstable-0.7.6.0.20191104";
> +  version = "unstable-0.8.0-20250721";
> +
> +  src = fetchFromGitHub {
> +    owner = "Pingus";
> +    repo = "pingus";
> +    rev = "b0ceeeeb95428c73b1b81208211535c61acfc5d0";
> +    sha256 = "sha256-S0JBAYHCFnEmfweJ7pFr+nbgLHVQDECP4DuJ5YunoOA=";

```
error: hash mismatch in fixed-output derivation '/nix/store/8kfjaxqpjgjmbzsgskq4za6pzgjr8vp1-source.drv':
     specified: sha256-S0JBAYHCFnEmfweJ7pFr+nbgLHVQDECP4DuJ5YunoOA=
        got:    sha256-jQYZM7VLqbl9/+QXyswEXdGmwOq/nxRzWARvcDqNM9M=
```
