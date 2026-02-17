From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sacremoses: 0.0.35 -> 0.1.1
Date: Tue, 17 Feb 2026 18:20:47 +0000
Message-ID: <491271.rc2818444188@nixpkgs.nixlore.dev>
In-Reply-To: <491271.rc2818437717@nixpkgs.nixlore.dev>
References: <491271@nixpkgs.nixlore.dev> <491271.rc2818437717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491271#discussion_r2818444188
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
> @@ -1,38 +1,43 @@
> [...]
> +
>    click,
> -  six,
> -  tqdm,
>    joblib,
> -  pytest,
> +  regex,
> +  tqdm,

Either way is fine. We usually add a comment labeling the start of each category (build-system, dependencies, tests,...)
