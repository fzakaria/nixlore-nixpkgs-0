From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pq-parquet: init at 1.0.8
Date: Sat, 06 Jun 2026 11:19:18 +0000
Message-ID: <520394.rc3367194397@nixpkgs.nixlore.dev>
In-Reply-To: <520394.rc3367144908@nixpkgs.nixlore.dev>
References: <520394@nixpkgs.nixlore.dev> <520394.rc3367144908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520394#discussion_r3367194397
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pq/pq-parquet/package.nix b/pkgs/by-name/pq/pq-parquet/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "OrlovEvgeny";
> +    repo = "pq";
> +    # tag = "v${finalAttrs.version}";
> +    rev = "8703bc83def866bb3fe7d66f73b2713627a0fef4";

the tag 1.0.8 is not rev 8703bc83def866bb3fe7d66f73b2713627a0fef4.

tag 1.0.8 has 1.0.7 in cargo.toml which can't pass versionCheckHook
