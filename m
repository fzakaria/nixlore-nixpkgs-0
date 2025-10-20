From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] duckmarines: build from source, add love 11 support, move to by-name, fix license
Date: Mon, 20 Oct 2025 15:26:26 +0000
Message-ID: <447796.rc2445351700@nixpkgs.nixlore.dev>
In-Reply-To: <447796.rc2443395511@nixpkgs.nixlore.dev>
References: <447796@nixpkgs.nixlore.dev> <447796.rc2443395511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447796#discussion_r2445351700
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckmarines/love-11-support.patch b/pkgs/by-name/du/duckmarines/love-11-support.patch
> @@ -0,0 +1,842 @@
> [...]
> +Date: Sat, 1 Jun 2019 00:39:11 +0100
> +Subject: [PATCH 1/4] updated setColor and getInfo
> +
> +---
> + conf.lua                           |   2 +-
> + configuration.lua                  |   2 +-
> + main.lua                           |   2 +-
> + menu.lua                           |  10 +++++-----

The GitHub PR patch definitely seems like it should be stable but I'm not sure if it's worth to create exception for it just to save 30 KB.
