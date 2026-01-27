From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Tue, 27 Jan 2026 20:54:08 +0000
Message-ID: <484501.rc2733790759@nixpkgs.nixlore.dev>
In-Reply-To: <484501.rc2733769132@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev> <484501.rc2733769132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#discussion_r2733790759
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mpv.nix b/nixos/modules/programs/mpv.nix
> @@ -0,0 +1,257 @@
> [...]
> +
> +  mpvPackage =
> +    if cfg.scripts == [ ] then cfg.package else pkgs.mpv.override { inherit (cfg) scripts; };
> +
> +in
> +{
> +  meta.maintainers = [
> +    # TODO (cc thiagokokada chuangzhu)

I am barely maintaining the home-manager module, so I definitely don't want to maintain it here.

But sure, if you want to maintain it it is fine. Sadly there isn't a better way to share a module between NixOS and home-manager.
