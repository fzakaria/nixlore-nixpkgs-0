From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Fri, 25 Sep 2026 14:31:20 +0000
Message-ID: <519077.rc4105535544@nixpkgs.nixlore.dev>
In-Reply-To: <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r4105535544
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut2004/data.nix b/pkgs/by-name/ut/ut2004/data.nix
> @@ -0,0 +1,42 @@
> [...]
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    libarchive
> +    unshield
> +  ];
> +
> +  unpackPhase = ''

Missing phase hooks.
