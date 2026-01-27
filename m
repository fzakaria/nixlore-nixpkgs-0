From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: disable optional features per default as they are experimental
Date: Tue, 27 Jan 2026 16:10:20 +0000
Message-ID: <470490.rc2732769964@nixpkgs.nixlore.dev>
In-Reply-To: <470490.rc2732460023@nixpkgs.nixlore.dev>
References: <470490@nixpkgs.nixlore.dev> <470490.rc2732460023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470490#discussion_r2732769964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -81,22 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  mesonFlags = [
> -    "-Dplugin-notification-sound=enabled"
> -    "-Dplugin-rtp-h264=enabled"
> -    "-Dplugin-rtp-msdk=enabled"
> -    "-Dplugin-rtp-vaapi=enabled"
> -    "-Dplugin-rtp-vp9=enabled"
> -  ];
> -

Good idea!
