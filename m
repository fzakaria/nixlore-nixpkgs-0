From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayfire: 0.9.0 -> 0.10.0
Date: Tue, 02 Sep 2025 12:09:01 +0000
Message-ID: <439439.rc2315886407@nixpkgs.nixlore.dev>
In-Reply-To: <439439.patch.1c1009114f15@nixpkgs.nixlore.dev>
References: <439439@nixpkgs.nixlore.dev> <439439.patch.1c1009114f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439439#discussion_r2315886407
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -56,11 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
>      wayland-protocols
>      xorg.xcbutilwm
>      nlohmann_json

I don't think nlohmann_json is used anymore in 0.10.0
