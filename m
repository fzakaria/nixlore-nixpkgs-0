From: "temidaradev" <temidaradev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.6.0 -> 0.8.2
Date: Wed, 01 Jul 2026 14:42:45 +0000
Message-ID: <537448.rc3506834095@nixpkgs.nixlore.dev>
In-Reply-To: <537448.rc3506794390@nixpkgs.nixlore.dev>
References: <537448@nixpkgs.nixlore.dev> <537448.rc3506794390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537448#discussion_r3506834095
X-GitHub-Login: temidaradev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -119,6 +124,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      gappsWrapperArgs+=(
>        --chdir $out/bin
>        --prefix PATH : ${lib.makeBinPath [ yt-dlp ]}
> +      --prefix LD_LIBRARY_PATH : ${libayatana-appindicator}/lib

will do this with squashing after burger
