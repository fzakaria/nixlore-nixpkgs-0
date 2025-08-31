From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.streamlit-jupyter: init at 0.3.1
Date: Sun, 31 Aug 2025 19:22:04 +0000
Message-ID: <438959.rc2312596437@nixpkgs.nixlore.dev>
In-Reply-To: <438959.patch.d0db2bbb2237@nixpkgs.nixlore.dev>
References: <438959@nixpkgs.nixlore.dev> <438959.patch.d0db2bbb2237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438959#discussion_r2312596437
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamlit-jupyter/default.nix b/pkgs/development/python-modules/streamlit-jupyter/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "streamlit-jupyter";
> +  version = "0.3.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.6";

not necessary I think?
