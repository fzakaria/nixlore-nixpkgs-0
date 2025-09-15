From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] euporie: init at 2.8.12
Date: Mon, 15 Sep 2025 11:19:52 +0000
Message-ID: <440551.rc2348679600@nixpkgs.nixlore.dev>
In-Reply-To: <440551.rc2348204529@nixpkgs.nixlore.dev>
References: <440551@nixpkgs.nixlore.dev> <440551.rc2348204529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440551#discussion_r2348679600
X-GitHub-Login: Aleksanaa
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

No, `lib.getExe` will throw a warning. We want to remove the assumption because a lot of people simply ignore the attribute even if the main executable name is different.
