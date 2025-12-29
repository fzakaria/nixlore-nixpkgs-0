From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] abcmidi: fix build
Date: Mon, 29 Dec 2025 12:54:45 +0000
Message-ID: <474528.rc2650912774@nixpkgs.nixlore.dev>
In-Reply-To: <474528.patch.957a8b0b0c66@nixpkgs.nixlore.dev>
References: <474528@nixpkgs.nixlore.dev> <474528.patch.957a8b0b0c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474528#discussion_r2650912774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abcmidi/package.nix b/pkgs/by-name/ab/abcmidi/package.nix
> @@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-OBlkk5Fq3ep+wZqFfSXNqrXtznisNFjn9uDVj/Q4Odk=";
>    };
>  
> +  # TODO: remove once https://github.com/sshlien/abcmidi/pull/15 merged

Why don't we vendor that patch instead?
