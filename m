From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_sdr-j-fm:_3.16-unstable-2023-12-07_=E2=86=92_3.?= =?utf-8?q?20-2025-10-07?=
Date: Sat, 04 Oct 2025 17:21:08 +0000
Message-ID: <448315.rc2404103963@nixpkgs.nixlore.dev>
In-Reply-To: <448315.rc2404076630@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev> <448315.rc2404076630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315#discussion_r2404103963
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdr-j-fm/default.nix b/pkgs/applications/radio/sdr-j-fm/default.nix
> @@ -50,19 +56,33 @@ stdenv.mkDerivation (finalAttrs: {
>        # All of these features don't require an external dependencies, although it
>        # may be implied - upstraem bundles everything they need in their repo.
>        AIRSPY = true;
> -      SDRPLAY = true;
> -      SDRPLAY_V3 = true;

> Do you mean disable sdrplay support?

No. I'm complaining that you simply moved these lines downwards, but haven't changed anything substantial.
