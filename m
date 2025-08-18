From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Pacakges.clx-sdk-xms: init at 1.0.0
Date: Mon, 18 Aug 2025 01:57:57 +0000
Message-ID: <434604.rc2281142469@nixpkgs.nixlore.dev>
In-Reply-To: <434604.patch.709056bd4543@nixpkgs.nixlore.dev>
References: <434604@nixpkgs.nixlore.dev> <434604.patch.709056bd4543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434604#discussion_r2281142469
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clx-sdk-xms/default.nix b/pkgs/development/python-modules/clx-sdk-xms/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "clx-sdk-xms";
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-y4UFSDsvEzcWuw9c0ov5dPsFszMX/abnMUQGkG2GL44=";
> +  };

you should use fetchFromGitHub here instead, especially since it includes tests at pypi does not
