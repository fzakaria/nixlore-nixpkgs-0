From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: init at 2.3.5
Date: Fri, 19 Sep 2025 18:56:50 +0000
Message-ID: <444393.rc2364151527@nixpkgs.nixlore.dev>
In-Reply-To: <444393.rc2364112258@nixpkgs.nixlore.dev>
References: <444393@nixpkgs.nixlore.dev> <444393.rc2364112258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444393#discussion_r2364151527
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    owner = "lely_industries";
> +    repo = "lely-core";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-PuNE/lKsNNd4KDEcSsaz+IfP2hgT5M5VgLY1kVy1KCc=";
> +  };
> +

I tried to fiddle with that,
my approach was defining "bin" "lib" "dev", which remarked missing "doc", but I'll gladly try your approach, thanks! :)
