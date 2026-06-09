From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 09 Jun 2026 14:43:25 +0000
Message-ID: <521460.rc3381545277@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc3381478447@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc3381478447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3381545277
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    libglvnd
> +    alsa-lib
> +    libpulseaudio
> +    flac
> +    libxslt
> +    stdenv.cc.cc.lib
> +  ]
> +  ++ electron_42.buildInputs;

I can dig through them right now and see if I can narrow it to a few instead of such a broad inclusion.
