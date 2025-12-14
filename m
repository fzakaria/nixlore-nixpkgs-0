From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tantivy: init at 0.25.1
Date: Sun, 14 Dec 2025 14:37:02 +0000
Message-ID: <470444.rc2617186675@nixpkgs.nixlore.dev>
In-Reply-To: <470444.rc2616622626@nixpkgs.nixlore.dev>
References: <470444@nixpkgs.nixlore.dev> <470444.rc2616622626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470444#discussion_r2617186675
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tantivy/default.nix b/pkgs/development/python-modules/tantivy/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tantivy";
> +  version = "0.25.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Missed the repo! I was looking into the main one.
Also, there is no link to it on the [Pypi page](https://pypi.org/project/tantivy).
