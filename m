From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Tue, 02 Dec 2025 05:47:33 +0000
Message-ID: <466475.rc2579664743@nixpkgs.nixlore.dev>
In-Reply-To: <466475.rc2573366544@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.rc2573366544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2579664743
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

Added the link, thank you!
