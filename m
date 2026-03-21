From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libreoffice-fresh: 25.8.2.2 -> 26.2.1.2, libreoffice-still: 25.2.6.2 -> 25.8.5.2, libreoffice-collabora: 25.04.1-1 -> 25.04.9-4
Date: Sat, 21 Mar 2026 22:52:44 +0000
Message-ID: <502046.rc2970459525@nixpkgs.nixlore.dev>
In-Reply-To: <502046.patch.5733caf502cf@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev> <502046.patch.5733caf502cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046#discussion_r2970459525
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -584,6 +584,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # TODO: package these as system libraries
>      "--without-system-altlinuxhyph"
>      "--without-system-libeot"
> +    "--without-system-afdko"

We seem to have it (in `python3Packages`, I think replacing `python3` with a `withPackages` expression would work). Or does it break with our version?
