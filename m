From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Sat, 03 Oct 2026 04:37:14 +0000
Message-ID: <566996.rc4171710209@nixpkgs.nixlore.dev>
In-Reply-To: <566996.rc4150058634@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.rc4150058634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4171710209
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +      inherit updateScript;
> +    };
> +
> +    sourceRoot = ".";
> +
> +    installPhase = ''
> +      mkdir -p $out/Applications
> +      cp -R CrossOver.app $out/Applications/

Ah, sure.
