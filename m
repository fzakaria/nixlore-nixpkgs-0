From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Mon, 16 Mar 2026 09:05:30 +0000
Message-ID: <499992.rc2939015198@nixpkgs.nixlore.dev>
In-Reply-To: <499992.patch.d80f5c6b59ce@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev> <499992.patch.d80f5c6b59ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#discussion_r2939015198
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anki-audio/default.nix b/pkgs/development/python-modules/anki-audio/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  pythonImportsCheck = [ "anki_audio" ];
> +
> +  meta = {
> +    description = "Audio binaries (mpv, lame) for Anki";
> +    homepage = "https://github.com/ankitects/anki-bundle-extras";
> +    platforms = lib.platforms.darwin;
> +    license = lib.licenses.gpl2Plus;

Why? If the source code is actually available then build from source instead.
