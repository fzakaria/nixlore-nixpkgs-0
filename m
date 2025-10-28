From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: disable libcosmicAppHook includeSettings by default
Date: Tue, 28 Oct 2025 11:04:41 +0000
Message-ID: <456211.rc2469082581@nixpkgs.nixlore.dev>
In-Reply-To: <456211@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211#discussion_r2469082581
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
> @@ -8,6 +8,11 @@
>    nix-update-script,
>    nixosTests,
>  }:
> +let
> +  libcosmicAppHook' = (libcosmicAppHook.__spliced.buildHost or libcosmicAppHook).override {

What does `libcosmicAppHook.__spliced.buildHost` do / accomplish here?
