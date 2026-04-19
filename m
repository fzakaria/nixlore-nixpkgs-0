From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 23:43:24 +0000
Message-ID: <509450.rc3107699520@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107561519@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107561519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107699520
X-GitHub-Login: bmillwood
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

yes, correct about what I meant; I should perhaps have been clearer that I wasn't suggesting a change but explaining a change that I'd considered suggesting and decided not to (just in case I'd missed reasons why it was good after all)
