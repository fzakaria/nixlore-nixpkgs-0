From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Mon, 16 Mar 2026 18:26:39 +0000
Message-ID: <499992.rc2942162959@nixpkgs.nixlore.dev>
In-Reply-To: <499992.patch.bf8fce55ec27@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev> <499992.patch.bf8fce55ec27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#discussion_r2942162959
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "anki-mac-helper";
> +  version = "0.1.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ankitects";
> +    repo = "anki";
> +    rev = "25.09.2";

This doesn't seem to correspond to 0.1.1 as the latter was released on 2025-06-13.
