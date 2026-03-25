From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Wed, 25 Mar 2026 16:48:02 +0000
Message-ID: <436806.rc2989619519@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2304256238@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2304256238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2989619519
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  libGL,
> +  libXxf86vm,
> +  libpulseaudio,
> +}:
> +let
> +  buildNimPackage' = buildNimPackage.override {
> +    nim2 = nim-1_0; # Intended for Nim 1, but resolves to Nim 2 because of "nim >= 1.6.2" in animdustry.nimble
> +  };

Resolved in bfe7852d1f828c60f9baff91d8d8d75cd5f60e62.
