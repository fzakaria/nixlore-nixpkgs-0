From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Sun, 23 Aug 2026 13:57:24 +0000
Message-ID: <553430.rc3838679319@nixpkgs.nixlore.dev>
In-Reply-To: <553430.rc3838604783@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev> <553430.rc3838604783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#discussion_r3838679319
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

i appreciated the [comment](https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5383930272) from @djacu about adding some explanation, so if you don't mind i will keep those comments in...

i have added additional comments with _justification_ as you requested, which is also a great idea! thank you so much for your suggestion.
