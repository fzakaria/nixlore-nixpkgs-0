From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Sun, 30 Nov 2025 08:43:49 +0000
Message-ID: <466475.rc2573516189@nixpkgs.nixlore.dev>
In-Reply-To: <466475.rc2573366544@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.rc2573366544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2573516189
X-GitHub-Login: ryota2357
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

Sorry, I couldn't find a file equivalent to CHANGELOG in the repository.
