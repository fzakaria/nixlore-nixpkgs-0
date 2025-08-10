From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Sun, 10 Aug 2025 16:08:01 +0000
Message-ID: <432183.rc2265345365@nixpkgs.nixlore.dev>
In-Reply-To: <432183.rc2265334316@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.rc2265334316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2265345365
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -15,6 +15,8 @@
>    legendary-heroic,
>    nile,
>    comet-gog,
> +  galaxy-dummy-service,
> +  heroic-epic-integration,

Did not realize that. Here's a PR that bumps it to 0.4. I think reverting it back to 0.3 is best. https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/pull/4863
