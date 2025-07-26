From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discord-webhook: init at 1.4.1
Date: Sat, 26 Jul 2025 18:05:30 +0000
Message-ID: <428383.rc2233127986@nixpkgs.nixlore.dev>
In-Reply-To: <428383.rc2232883034@nixpkgs.nixlore.dev>
References: <428383@nixpkgs.nixlore.dev> <428383.rc2232883034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428383#discussion_r2233127986
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discord-webhook/default.nix b/pkgs/development/python-modules/discord-webhook/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    requests
> +    httpx # Optional, required for async support.
> +  ];
> +
> +  pythonImportsCheck = [
> +    "discord_webhook"
> +  ];
> +

Added
