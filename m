From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Sun, 07 Jun 2026 17:24:21 +0000
Message-ID: <528117.rc3369771218@nixpkgs.nixlore.dev>
In-Reply-To: <528117.patch.c75173aedc75@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev> <528117.patch.c75173aedc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117#discussion_r3369771218
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gulp-cli/package.nix b/pkgs/by-name/gu/gulp-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gulpjs";
> +    repo = "gulp-cli";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-eLorGF/aZwzi+c6sabmgkqvryNtznt3mJVc/Vmfa9aE=";
> +  };
> +
> +  nodejs = nodejs_22;

Is there any reason that the package needs v22 specifically? Generally we prefer to always use the newest version possible (in this case just `nodejs`).
