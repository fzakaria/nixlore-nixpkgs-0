From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-auditable: Refactor & clean-up, to by-name, 0.6.5 -> 0.7.2
Date: Thu, 24 Sep 2026 13:36:36 +0000
Message-ID: <464651.rc4094225679@nixpkgs.nixlore.dev>
In-Reply-To: <464651.rc4086777707@nixpkgs.nixlore.dev>
References: <464651@nixpkgs.nixlore.dev> <464651.rc4086777707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464651#discussion_r4094225679
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-auditable/package.nix b/pkgs/by-name/ca/cargo-auditable/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  buildPackages,
> +  callPackage,
> +  makeRustPlatform,
> +}:
> +let
> +  # Need to use the build platform rustc and Cargo so that
> +  # we don't infrec

Ah, thank you! "Infrec" is a new term to me, but that makes perfect sense given the explanation.
