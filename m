From: "4ever2" <4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.verified-extraction: init at 1.0.0
Date: Wed, 25 Mar 2026 14:36:47 +0000
Message-ID: <503111.rc2988683214@nixpkgs.nixlore.dev>
In-Reply-To: <503111.rc2988467646@nixpkgs.nixlore.dev>
References: <503111@nixpkgs.nixlore.dev> <503111.rc2988467646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503111#discussion_r2988683214
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/verified-extraction/default.nix b/pkgs/development/coq-modules/verified-extraction/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  dune_3,
> +  ceres-bs,
> +  equations,
> +  metarocq-erasure-plugin,
> +  version ? null,
> +}:
> +
> +(mkCoqDerivation {

No, that was not on purpose, it's removed now.
