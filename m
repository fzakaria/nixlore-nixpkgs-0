From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Sun, 23 Aug 2026 13:24:54 +0000
Message-ID: <553430.rc3838604783@nixpkgs.nixlore.dev>
In-Reply-To: <553430.patch.3f179d021b4c@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev> <553430.patch.3f179d021b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#discussion_r3838604783
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
> @@ -9,10 +9,13 @@
>    meson,
>    ninja,
>    freebsd,
> +  # session tracking with (e)logind to arbitrate resource access

These comments really don't add much here. What I'd like to see is actual reasoning for why these knobs are even exposed, even if it is "finix wants this".
