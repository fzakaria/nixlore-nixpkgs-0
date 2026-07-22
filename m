From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Wed, 22 Jul 2026 15:04:46 +0000
Message-ID: <504934.rc3631366888@nixpkgs.nixlore.dev>
In-Reply-To: <504934.rc3031464568@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.rc3031464568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3631366888
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +      hash = "sha256-zbvAfaEzFf1f6WrKdeYeBZND4KEHdvsgX4OKlQ+49vQ=";
> +    };
> +
> +    buildPhase = ''
> +      runHook preBuild
> +      # nothing for now
> +      runHook postBuild
> +    '';

(there is a Makefile, but it's calling various FHS-centric tools, so we don't use it)
