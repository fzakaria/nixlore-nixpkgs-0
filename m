From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedparser-sgmllib: init at 2.1.0
Date: Mon, 10 Aug 2026 21:51:33 +0000
Message-ID: <551220.rc3753667398@nixpkgs.nixlore.dev>
In-Reply-To: <551220.patch.98a5088236f6@nixpkgs.nixlore.dev>
References: <551220@nixpkgs.nixlore.dev> <551220.patch.98a5088236f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551220#discussion_r3753667398
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedparser-sgmllib/default.nix b/pkgs/development/python-modules/feedparser-sgmllib/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  fetchPypi,
> +  pytestCheckHook,
> +  setuptools,
> +  poetry-core,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "feedparser_sgmllib";

```suggestion
  pname = "feedparser-sgmllib";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
