From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 17:06:05 +0000
Message-ID: <571327.rc4209689456@nixpkgs.nixlore.dev>
In-Reply-To: <571327.rc4208739618@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.rc4208739618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4209689456
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -170,15 +160,14 @@ let
> [...]
>          libiio
>          libad9361
>        ];
>      };
> -    gr-iio = {
> -      cmakeEnableFlag = "GR_IIO";
> -      runtime = [ libiio ];
> -    };

`libad9361` was moved from `gr-pdu` to `gr-iio` in the process of cutting unused dependency (since gr-pdu does not use it).
