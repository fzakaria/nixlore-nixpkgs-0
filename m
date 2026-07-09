From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313.pkgs.signalbot: init at 0.19.1
Date: Thu, 09 Jul 2026 14:37:10 +0000
Message-ID: <444104.rc3552455453@nixpkgs.nixlore.dev>
In-Reply-To: <444104.patch.d845aacef9ba@nixpkgs.nixlore.dev>
References: <444104@nixpkgs.nixlore.dev> <444104.patch.d845aacef9ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444104#discussion_r3552455453
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/signalbot/default.nix b/pkgs/development/python-modules/signalbot/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  packaging,
> +}:
> +buildPythonPackage rec {
> +  pname = "signalbot";
> +  version = "0.19.1";
> +  format = "pyproject";
> +
> +  src = fetchPypi {

Usually we prefer to fetch the source directly (`fetchFromGitHub`)
