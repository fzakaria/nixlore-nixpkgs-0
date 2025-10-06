From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Mon, 06 Oct 2025 09:03:14 +0000
Message-ID: <440513.rc2405414729@nixpkgs.nixlore.dev>
In-Reply-To: <440513.rc2404265149@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.rc2404265149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2405414729
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otterwiki/package.nix b/pkgs/by-name/ot/otterwiki/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    sqlalchemy
> +    flask-sqlalchemy
> +    flask
> +    jinja2
> +    gitpython
> +    cython
> +
> +    (mistune.overridePythonAttrs (oldAttrs: rec {

Added :+1:
