From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realrtcw: init at 5.44c
Date: Mon, 30 Nov 2026 10:26:05 +0000
Message-ID: <594611.rc4737795131@nixpkgs.nixlore.dev>
In-Reply-To: <594611.patch.80c15ae78c93@nixpkgs.nixlore.dev>
References: <594611@nixpkgs.nixlore.dev> <594611.patch.80c15ae78c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594611#discussion_r4737795131
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/realrtcw/package.nix b/pkgs/by-name/re/realrtcw/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    libvorbis
> +    zlib
> +    openal-soft
> +    freetype
> +    libjpeg
> +  ];
> +
> +  NIX_LDFLAGS = "-lSDL3";

With __structuredAttrs this will not be exported, so either it needs to be moved into `env` or it isn't needed after all and can be removed.
