From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.alphaess: ini at 0.7.3
Date: Wed, 11 Feb 2026 01:46:50 +0000
Message-ID: <476619.rc2791076811@nixpkgs.nixlore.dev>
In-Reply-To: <476619.patch.18f3e8008fed@nixpkgs.nixlore.dev>
References: <476619@nixpkgs.nixlore.dev> <476619.patch.18f3e8008fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476619#discussion_r2791076811
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alphaessopenapi/default.nix b/pkgs/development/python-modules/alphaessopenapi/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "sha256-ECOL1fCJDL9OEDKElw9yAzF5SF3RB/6TrgK26ddtSzw=";
> +  };
> +
> +  pyproject = true;
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [

this is called `dependencies` now
