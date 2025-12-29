From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] abcmidi: fix build
Date: Mon, 29 Dec 2025 13:01:00 +0000
Message-ID: <474528.rc2650923840@nixpkgs.nixlore.dev>
In-Reply-To: <474528.rc2650912774@nixpkgs.nixlore.dev>
References: <474528@nixpkgs.nixlore.dev> <474528.rc2650912774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474528#discussion_r2650923840
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abcmidi/package.nix b/pkgs/by-name/ab/abcmidi/package.nix
> @@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-OBlkk5Fq3ep+wZqFfSXNqrXtznisNFjn9uDVj/Q4Odk=";
>    };
>  
> +  # TODO: remove once https://github.com/sshlien/abcmidi/pull/15 merged

Given the large diff `+851, -1,690` and lack of upstream review, I prefer falling back to `gnu17` as a temporary fix for the build error.
