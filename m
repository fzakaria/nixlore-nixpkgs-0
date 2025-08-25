From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Mon, 25 Aug 2025 23:11:40 +0000
Message-ID: <436806.rc2299332416@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2298535865@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2298535865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2299332416
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +    mv $out/bin/main $out/bin/animdustry
> +    wrapProgram $out/bin/animdustry \
> +      --suffix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          libpulseaudio
> +        ]
> +      }

So I would like to keep the current `wrapProgram` way.
