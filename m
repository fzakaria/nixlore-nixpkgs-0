From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Sun, 23 Aug 2026 22:53:19 +0000
Message-ID: <553430.rc3839816463@nixpkgs.nixlore.dev>
In-Reply-To: <553430.rc3838604783@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev> <553430.rc3838604783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#discussion_r3839816463
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
> @@ -9,10 +9,13 @@
>    meson,
>    ninja,
>    freebsd,
> +  # session tracking with (e)logind to arbitrate resource access

that is fair. i'll push something shortly. thanks again for your review, it really is appreciated :bowing_man:
