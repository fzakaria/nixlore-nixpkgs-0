From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.habanero: adding missing dependencies
Date: Mon, 16 Mar 2026 15:17:14 +0000
Message-ID: <497160.rc2941039384@nixpkgs.nixlore.dev>
In-Reply-To: <497160.rc2937352584@nixpkgs.nixlore.dev>
References: <497160@nixpkgs.nixlore.dev> <497160.rc2937352584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497160#discussion_r2941039384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/habanero/default.nix b/pkgs/development/python-modules/habanero/default.nix
> @@ -30,6 +32,8 @@ buildPythonPackage rec {
>      httpx
>      tqdm
>      urllib3
> +    packaging
> +    pyyaml

It is not even used there 🤔 

https://github.com/search?q=repo%3Asckott%2Fhabanero%20pyyaml&type=code
