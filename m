From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swipe-card: init
Date: Wed, 01 Jul 2026 06:55:53 +0000
Message-ID: <532375.rc3503852714@nixpkgs.nixlore.dev>
In-Reply-To: <532375.patch.b820911ef9c6@nixpkgs.nixlore.dev>
References: <532375@nixpkgs.nixlore.dev> <532375.patch.b820911ef9c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532375#discussion_r3503852714
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Card that allows you to swipe throught multiple cards for Home Assistant Lovelace";
> +    homepage = "https://github.com/bramkragten/swipe-card";
> +    changelog = "https://github.com/bramkragten/swipe-card/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ gambled23 ];

You also need to add yourself to maintainer-list.nix. Either here or in your other PR
