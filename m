From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{httpxthrottlecache,edgartools}: init at 0.7.0, 5.62.1
Date: Wed, 04 Nov 2026 15:49:40 +0000
Message-ID: <582900.rc4469790321@nixpkgs.nixlore.dev>
In-Reply-To: <582900.rc4468596833@nixpkgs.nixlore.dev>
References: <582900@nixpkgs.nixlore.dev> <582900.rc4468596833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582900#discussion_r4469790321
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpxthrottlecache/default.nix b/pkgs/development/python-modules/httpxthrottlecache/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "httpxthrottlecache";
> +  version = "0.7.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Now fetches the upstream GitHub tag. edgartools is in the same PR and also comes from GitHub.
