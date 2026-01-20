From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uhd: fix Darwin build (fixes also Gnuradio build)
Date: Tue, 20 Jan 2026 14:23:46 +0000
Message-ID: <481933.rc2708577495@nixpkgs.nixlore.dev>
In-Reply-To: <481933.rc2708553998@nixpkgs.nixlore.dev>
References: <481933@nixpkgs.nixlore.dev> <481933.rc2708553998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481933#discussion_r2708577495
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
> @@ -234,6 +233,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://uhd.ettus.com/";
>      license = lib.licenses.gpl3Plus;
>      platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    # Upstream would have liked to support Darwin platforms, but it doesn't
> +    # work unforetunately, see:

> unfortunately

Thanks!
