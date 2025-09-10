From: "Th0ught09" <Th0ught09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.gruvbox: unstable-2022-04-19 -> 2.0.1
Date: Wed, 10 Sep 2025 16:37:36 +0000
Message-ID: <441723.c3275704501@nixpkgs.nixlore.dev>
In-Reply-To: <441723@nixpkgs.nixlore.dev>
References: <441723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441723#issuecomment-3275704501
X-GitHub-Login: Th0ught09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, welcome to Nixpkgs! A few points:
> 
>     * Commit and PR title should both be `tmuxPlugins.gruvbox: unstable-2022-04-19 -> unstable-2025-09-10`. (see the [documentation for that](https://github.com/nixos/nixpkgs/blob/master/pkgs/README.md#commit-conventions))
> 
>     * Not all packages have tests, so there's none to run here. In that case you don't have to (and shouldn't because it may cause confusion IMO) check the "nixos tests" and "package tests" checkboxes. But generally, you can just run `nix-build -A foopackage.passthru.tests` if applicable.
> 
>     * `nixpkgs-review pr 441723` works fine on my end. You may have to authenticate your github account if you are getting ratelimited through the github cli with `gh auth login`. `nixpkgs-review` will then pick up your token automatically and fetch eval results that way. If nothing works, you can always resort to `nixpkgs-review rev HEAD`, but that requires a full clone and a lot of available memory (upwards of 13GiB), so I'd understand why you wouldn't do that.

thanks sm, appreciate the feedback :)
