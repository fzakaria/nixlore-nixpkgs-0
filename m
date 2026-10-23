From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libpng12: drop
Date: Fri, 23 Oct 2026 17:59:46 +0000
Message-ID: <577920.rc4362695831@nixpkgs.nixlore.dev>
In-Reply-To: <577920.rc4362249956@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev> <577920.rc4362249956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920#discussion_r4362695831
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -209,7 +209,6 @@ rec {
>          flac
>          libglut
>          libjpeg
> -        libpng12

I know this is problematic, but that particular issue might not affect us (because there is no such thing as a system library on nixos in the first place). And either way, `libpng12` needs to go, i am not willing to basically break all appimages throwing a `meta.knownVulnerabilities` at it (the only real alternative).
