From: "joaquingatica" <joaquingatica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Mon, 08 Jun 2026 13:56:32 +0000
Message-ID: <528117.rc3373750735@nixpkgs.nixlore.dev>
In-Reply-To: <528117.rc3369771218@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev> <528117.rc3369771218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117#discussion_r3373750735
X-GitHub-Login: joaquingatica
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

@GraysonTinker thanks for reviewing and for the feedback! The only reason was that v22 is the one I use daily and know for a fact works without issue. I just unpinned to use the latest version, and has been working just fine as well so far.
