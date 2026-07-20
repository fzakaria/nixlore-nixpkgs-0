From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-rs: 0.14.4 -> 0.15.3
Date: Mon, 20 Jul 2026 08:14:32 +0000
Message-ID: <534714.rc3612840266@nixpkgs.nixlore.dev>
In-Reply-To: <534714.patch.80d94bb38e52@nixpkgs.nixlore.dev>
References: <534714@nixpkgs.nixlore.dev> <534714.patch.80d94bb38e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534714#discussion_r3612840266
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -126,7 +161,43 @@ let
> [...]
> +    "png"
> +    "rtp"
> +    "rtsp"
> +    "tracers"
> +    "videofx"
> +    "webp"
> +    "webrtc"
> +  ];

Is this list actually complete? Looking at the build outputs, `gstrsflv.pc` and `gstrsvalidate.pc` seem to be missing
