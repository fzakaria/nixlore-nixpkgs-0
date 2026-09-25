From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portless: init at 0.15.5
Date: Fri, 25 Sep 2026 13:14:09 +0000
Message-ID: <555014.rc4104837543@nixpkgs.nixlore.dev>
In-Reply-To: <555014.rc3941305961@nixpkgs.nixlore.dev>
References: <555014@nixpkgs.nixlore.dev> <555014.rc3941305961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555014#discussion_r4104837543
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/portless.nix b/nixos/modules/services/development/portless.nix
> @@ -0,0 +1,103 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...

I kept `...` because the module system passes additional arguments such as `options`. Removing it causes module evaluation to fail.
