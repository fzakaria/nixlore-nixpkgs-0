From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apophenia: init at 1.0
Date: Mon, 08 Sep 2025 22:16:53 +0000
Message-ID: <440621.rc2331493744@nixpkgs.nixlore.dev>
In-Reply-To: <440621.patch.44118d7a9ea1@nixpkgs.nixlore.dev>
References: <440621@nixpkgs.nixlore.dev> <440621.patch.44118d7a9ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440621#discussion_r2331493744
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apophenia/package.nix b/pkgs/by-name/ap/apophenia/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildInputs = [
> +    gsl.dev
> +    sqlite.dev
> +  ];
> +  propagatedBuildInputs = [
> +    gsl.dev
> +    sqlite.dev
> +  ];

I dont think setting both `buildInputs` & `propagatedBuildInputs` is required here, you can also drop the `.dev`
