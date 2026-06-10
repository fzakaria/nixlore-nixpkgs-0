From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.forge: 49.3 -> 50.1
Date: Wed, 10 Jun 2026 17:01:11 +0000
Message-ID: <530429.rc3390076914@nixpkgs.nixlore.dev>
In-Reply-To: <530429.patch.d72bb5916afe@nixpkgs.nixlore.dev>
References: <530429@nixpkgs.nixlore.dev> <530429.patch.d72bb5916afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530429#discussion_r3390076914
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/forge/default.nix b/pkgs/desktops/gnome/extensions/forge/default.nix
> @@ -10,13 +10,13 @@ let
> [...]
>    src = fetchFromGitHub {
>      owner = "forge-ext";
>      repo = "forge";
> -    rev = "a2fabeb5102d3b96661cde0e332c288bea21a1a5";
> -    hash = "sha256-nk2olkhNX7dIKO9xYR1yWaaKHjxtMv7mPvmUf2sCDD8=";
> +    rev = "0319a7125db1088556b159a69bbec77e111afca7";
> +    hash = "sha256-IyjHjL1RqxZZZgMnRlmavnae3OqZvRT6aSwKouQRopc=";
>    };

The `version` string uses a `-development` suffix even though the source is pinned to an immutable commit. In Nixpkgs-style versioning, this is typically expressed as either a released version (if `rev` is a tag) or an `unstable-<date>` style version (if `rev` is an unreleased snapshot). Aligning the version format with the pin helps users and update tooling understand what’s being packaged.
