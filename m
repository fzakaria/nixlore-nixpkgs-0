From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-appservice-discord: drop
Date: Sat, 27 Jun 2026 10:02:52 +0000
Message-ID: <529299.rc3485807542@nixpkgs.nixlore.dev>
In-Reply-To: <529299.rc3408892745@nixpkgs.nixlore.dev>
References: <529299@nixpkgs.nixlore.dev> <529299.rc3408892745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529299#discussion_r3485807542
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1433,6 +1433,7 @@ mapAliases {
>    material-kwin-decoration = throw "'material-kwin-decoration' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
>    mathlibtools = throw "mathlibtools has been removed as it was archived upstream in 2023"; # Added 2025-07-09
>    matomo_5 = throw "'matomo_5' has been renamed to/replaced by 'matomo'"; # Converted to throw 2025-10-27
> +  matrix-appservice-discord = throw "'matrix-appservice-discord' has been removed as it is no longer actively maintained upstream. Use the actively-maintained puppeting bridge 'mautrix-discord' instead"; # Added 2026-06-08

Hi, maintainer of that package here, I'm okay with having it get upstreamed (the main reason i didn't was that i felt like the way it handles the appservice.yaml may not be up to nixpkgs standards?)
Is there anything I can do to facilitate that?
