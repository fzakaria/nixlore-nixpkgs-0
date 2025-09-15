From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] euporie: init at 2.8.12
Date: Mon, 15 Sep 2025 11:08:13 +0000
Message-ID: <440551.rc2348648071@nixpkgs.nixlore.dev>
In-Reply-To: <440551.rc2348204529@nixpkgs.nixlore.dev>
References: <440551@nixpkgs.nixlore.dev> <440551.rc2348204529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440551#discussion_r2348648071
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/euporie/default.nix b/pkgs/development/python-modules/euporie/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    "mdit-py-plugins"
> +    "platformdirs"
> +  ];
> +
> +  meta = {
> +    description = "Jupyter notebooks in the terminal";
> +    homepage = "https://euporie.readthedocs.io/";
> +    license = lib.licenses.mit;

Is the package name not used by default?
