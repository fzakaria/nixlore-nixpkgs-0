From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.python-jsonrpc-server: drop"
Date: Fri, 14 Nov 2025 05:29:22 +0000
Message-ID: <461423.rc2525790178@nixpkgs.nixlore.dev>
In-Reply-To: <461423.patch.61598767dbea@nixpkgs.nixlore.dev>
References: <461423@nixpkgs.nixlore.dev> <461423.patch.61598767dbea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461423#discussion_r2525790178
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jsonrpc-server/default.nix b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-jsonrpc-server";
> +  version = "0.4.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.11";

is this correct ? the docs suggest it provides py2.7 and >3.4 implementations
