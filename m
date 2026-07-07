From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Tue, 07 Jul 2026 09:35:38 +0000
Message-ID: <538524.rc3535235530@nixpkgs.nixlore.dev>
In-Reply-To: <538524.patch.9728181b3a6f@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.patch.9728181b3a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3535235530
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobot/package.nix b/pkgs/by-name/na/nanobot/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +      typer
> +      websocket-client
> +      websockets
> +    ]
> +    ++ python-telegram-bot.optional-dependencies.socks
> +    ++ python-telegram-bot.optional-dependencies.webhooks;
> +
> +  optional-dependencies = with python3Packages; {

Why not put all the optional dependencies from the original pyproject.toml there?
