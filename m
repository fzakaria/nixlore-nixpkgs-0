From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motioneye: init at 0.43.1
Date: Sun, 22 Mar 2026 21:51:06 +0000
Message-ID: <502230.rc2972144860@nixpkgs.nixlore.dev>
In-Reply-To: <502230.patch.faa5144a470d@nixpkgs.nixlore.dev>
References: <502230@nixpkgs.nixlore.dev> <502230.patch.faa5144a470d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502230#discussion_r2972144860
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motioneye/package.nix b/pkgs/by-name/mo/motioneye/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +let
> +  pp = python3Packages;
> +in

this is unorthodox but not wrong.
