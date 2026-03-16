From: "f0rki" <f0rki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.habanero: adding missing dependencies
Date: Mon, 16 Mar 2026 16:27:46 +0000
Message-ID: <497160.rc2941514808@nixpkgs.nixlore.dev>
In-Reply-To: <497160.rc2937352584@nixpkgs.nixlore.dev>
References: <497160@nixpkgs.nixlore.dev> <497160.rc2937352584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497160#discussion_r2941514808
X-GitHub-Login: f0rki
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

the library is called just "yaml" when importing: https://github.com/search?q=repo%3Asckott%2Fhabanero+%22import+yaml%22&type=code
