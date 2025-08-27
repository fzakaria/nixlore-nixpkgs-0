From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Wed, 27 Aug 2025 15:03:53 +0000
Message-ID: <436806.rc2304256238@nixpkgs.nixlore.dev>
In-Reply-To: <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2304256238
X-GitHub-Login: RossSmyth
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

Looking closer, it is probably a good idea to use the latest commits that support Nim 2 and not the latest release.
```suggestion
```
