From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.python-join-api: init at 0.0.9
Date: Sun, 27 Jul 2025 06:57:43 +0000
Message-ID: <428760.rc2233796993@nixpkgs.nixlore.dev>
In-Reply-To: <428760.patch.d1c6d00c2ab1@nixpkgs.nixlore.dev>
References: <428760@nixpkgs.nixlore.dev> <428760.patch.d1c6d00c2ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428760#discussion_r2233796993
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-join-api/default.nix b/pkgs/development/python-modules/python-join-api/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-join-api";
> +  version = "0.0.9";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.6";

```suggestion

```
