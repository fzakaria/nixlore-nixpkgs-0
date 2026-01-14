From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sembr: init at 0.2.3-unstable-2025-08-03
Date: Wed, 14 Jan 2026 08:37:19 +0000
Message-ID: <479632.rc2689483825@nixpkgs.nixlore.dev>
In-Reply-To: <479632.rc2688450385@nixpkgs.nixlore.dev>
References: <479632@nixpkgs.nixlore.dev> <479632.rc2688450385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479632#discussion_r2689483825
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sembr/default.nix b/pkgs/development/python-modules/sembr/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    inherit cudaSupport;
> +  };
> +
> +  meta = {
> +    description = "A semantic linebreaker powered by transformers";

Thanks @qzylinra! I've removed the leading indefinite article (the "A").
