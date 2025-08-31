From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.streamlit-jupyter: init at 0.3.1
Date: Sun, 31 Aug 2025 19:21:58 +0000
Message-ID: <438959.rc2312596410@nixpkgs.nixlore.dev>
In-Reply-To: <438959.patch.933032acb476@nixpkgs.nixlore.dev>
References: <438959@nixpkgs.nixlore.dev> <438959.patch.933032acb476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438959#discussion_r2312596410
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stqdm/default.nix b/pkgs/development/python-modules/stqdm/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "stqdm";
> +  version = "0.0.5";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";

not necessary I think?
