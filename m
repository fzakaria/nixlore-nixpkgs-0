From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stockfish: init at 5.2.0
Date: Sun, 19 Jul 2026 11:35:06 +0000
Message-ID: <434628.rc3610468535@nixpkgs.nixlore.dev>
In-Reply-To: <434628.patch.1fda5e9b9d31@nixpkgs.nixlore.dev>
References: <434628@nixpkgs.nixlore.dev> <434628.patch.1fda5e9b9d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434628#discussion_r3610468535
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stockfish/default.nix b/pkgs/development/python-modules/stockfish/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  pythonOlder,
> +  setuptools,
> +  wheel,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```

Lets use `finalAttrs` nixpkgs pattern instead of `rec` to avoid its drawbacks!
- #315337
