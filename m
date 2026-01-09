From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.m2crypto : 0.45.1 -> 0.46.2 (python 3.14 support)
Date: Fri, 09 Jan 2026 19:59:37 +0000
Message-ID: <478186.rc2677467537@nixpkgs.nixlore.dev>
In-Reply-To: <478186.patch.7a56d3e42b1e@nixpkgs.nixlore.dev>
References: <478186@nixpkgs.nixlore.dev> <478186.patch.7a56d3e42b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478186#discussion_r2677467537
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
> @@ -11,16 +11,17 @@
> [...]
>  
> -  disabled = pythonOlder "3.7";
> -
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-0PyBqIKO2/QwhDKzBAvwa7JrrZWruefUaQthGFUeduw=";
> +  src = fetchFromGitLab {
> +    inherit (finalAttrs) pname version;

I this even used?
