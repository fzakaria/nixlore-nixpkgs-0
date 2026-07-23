From: "MachXNU" <MachXNU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: from 2.2.0 to 2.3.0
Date: Thu, 23 Jul 2026 13:27:37 +0000
Message-ID: <544104.rc3638456752@nixpkgs.nixlore.dev>
In-Reply-To: <544104.rc3638372105@nixpkgs.nixlore.dev>
References: <544104@nixpkgs.nixlore.dev> <544104.rc3638372105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544104#discussion_r3638456752
X-GitHub-Login: MachXNU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pico-sdk/package.nix b/pkgs/by-name/pi/pico-sdk/package.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
>        if withSubmodules then
>          "sha256-8ubZW6yQnUTYxQqYI6hi7s3kFVQhe5EaxVvHmo93vgk="

What do you mean?
We have the flag deciding if we want to fetch the submodules or not, so the hash changes. What’s wrong with it?
