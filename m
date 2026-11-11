From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.ajt-card-management: add nix-update-script
Date: Wed, 11 Nov 2026 06:33:51 +0000
Message-ID: <585818.c6788902196@nixpkgs.nixlore.dev>
In-Reply-To: <585818@nixpkgs.nixlore.dev>
References: <585818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585818#issuecomment-6788902196
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-update` doesn't use `nix-update` by default, as explained in the [docs](https://github.com/NixOS/nixpkgs/tree/master/pkgs#automatic-package-updates). An explicit `passthru.updateScript` provides a different update procedure and can improve version discovery. I think it's generally preferable to explicitly set one, even if the default updater already works.
> 
> Relevant discussions:
> 
>     * [pkgs/README: explain more accurately passthru.updateScript & r-ryantm #502056](https://github.com/NixOS/nixpkgs/pull/502056)
> 
>     * [pkgs/README: explain better why to use a `passthru.updateScript` #545903](https://github.com/NixOS/nixpkgs/pull/545903)

`buildAnkiAddon` sets `passthru.updateScript` to `nix-update` by default.
