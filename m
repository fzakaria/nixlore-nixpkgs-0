From: "gekoke" <gekoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiratui: init at 1.1.0
Date: Mon, 22 Sep 2025 08:12:54 +0000
Message-ID: <442025.rc2367070469@nixpkgs.nixlore.dev>
In-Reply-To: <442025.rc2365703744@nixpkgs.nixlore.dev>
References: <442025@nixpkgs.nixlore.dev> <442025.rc2365703744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442025#discussion_r2367070469
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
> @@ -53,8 +54,14 @@ let
> [...]
> +    passthru = {
> +      tests = {
> +        pytest = self.overridePythonAttrs { doCheck = true; };
> +      };
> +
> +      optional-dependencies = {
> +        yaml = [ pyyaml ];
> +      };

Done 59e315af7c52c28315a5a03419a20e6efb33f8c8
