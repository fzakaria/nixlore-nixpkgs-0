From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pluginlib: init at 0.10.0
Date: Tue, 30 Sep 2025 07:12:27 +0000
Message-ID: <447018.rc2390107416@nixpkgs.nixlore.dev>
In-Reply-To: <447018.patch.07ea07d45294@nixpkgs.nixlore.dev>
References: <447018@nixpkgs.nixlore.dev> <447018.patch.07ea07d45294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447018#discussion_r2390107416
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pluginlib/default.nix b/pkgs/development/python-modules/pluginlib/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Rockhopper-Technologies";
> +    repo = "pluginlib";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-mt3VE8iJPCmbws8bAdYMK9to446z8FQtsMZOlkLVUIU=";
> +  };
> +
> +  nativeBuildInputs = [

For python packages, you need to use `build-system` and `dependencies`
