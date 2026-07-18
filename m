From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdvd: init at 0-unstable-2026-09-19
Date: Sat, 18 Jul 2026 19:41:41 +0000
Message-ID: <444436.rc3609062959@nixpkgs.nixlore.dev>
In-Reply-To: <444436.rc2384407063@nixpkgs.nixlore.dev>
References: <444436@nixpkgs.nixlore.dev> <444436.rc2384407063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444436#discussion_r3609062959
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdvd/package.nix b/pkgs/by-name/cd/cdvd/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [ ncurses ];
> +
> +  nativeBuildInputs = [ tinyxxd ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D dvd $out/bin/${finalAttrs.meta.mainProgram}

Let's patch the makefile then.
