From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 22:42:08 +0000
Message-ID: <509450.rc3107624263@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107561519@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107561519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107624263
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,94 @@ rec {
> [...]
> +    ```
> +
> +    The migration instructions will be included in the NixOS documentation
> +    for this option.
> +
> +    When using this function, don't forget to add the option's value to
> +    `system.moduleStateVersions."your.module.stateVersion"` when your module is
> +    enabled.

Always including it is a very bad idea. Then when you investigate the value of the option, you're inundated with irrelevancies. The point is to list things that matter to *your* configuration.
