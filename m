From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Sun, 30 Nov 2025 05:23:18 +0000
Message-ID: <466475.rc2573366544@nixpkgs.nixlore.dev>
In-Reply-To: <466475.patch.f68c665bfbad@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.patch.f68c665bfbad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2573366544
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babeldoc/package.nix b/pkgs/by-name/ba/babeldoc/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    scikit-learn
> +  ]
> +  ++ httpx.optional-dependencies.socks
> +  ++ (with xsdata.optional-dependencies; cli ++ lxml ++ soap);
> +
> +  pythonImportsCheck = [ "babeldoc" ];
> +
> +  meta = {

changelog missing
