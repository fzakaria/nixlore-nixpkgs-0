From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: rename from nixos-rebuild-ng
Date: Wed, 09 Dec 2026 23:13:32 +0000
Message-ID: <599922.rc4865101024@nixpkgs.nixlore.dev>
In-Reply-To: <599922.patch.57b521348575@nixpkgs.nixlore.dev>
References: <599922@nixpkgs.nixlore.dev> <599922.patch.57b521348575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599922#discussion_r4865101024
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209231332.tX1TP3_DSJSs6bRZtmmiWmHTvkejNWGaZAPdgc-lZVM@z>

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -370,7 +370,7 @@ in
>      # These may be used in auxiliary scripts (ie not part of toplevel), so they are defined unconditionally.
>      system.build = {
>        inherit nixos-generate-config nixos-install;
> -      nixos-rebuild = nixos-rebuild-ng;
> +      nixos-rebuild = nixos-rebuild;

Let's switch to inherit like the rest.
