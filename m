From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Tue, 07 Jul 2026 13:43:31 +0000
Message-ID: <538524.rc3536928860@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535235530@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535235530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3536928860
X-GitHub-Login: blackheaven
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

Mirrored all feasible extras. `wecom` and `olostep` are omitted because their Python packages (`wecom-aibot-sdk-python`, `olostep`) are not packaged in nixpkgs; noted in a comment.
