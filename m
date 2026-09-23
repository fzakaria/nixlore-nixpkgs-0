From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-auditable: Refactor & clean-up, to by-name, 0.6.5 -> 0.7.2
Date: Wed, 23 Sep 2026 20:08:36 +0000
Message-ID: <464651.rc4086807171@nixpkgs.nixlore.dev>
In-Reply-To: <464651.rc4086777707@nixpkgs.nixlore.dev>
References: <464651@nixpkgs.nixlore.dev> <464651.rc4086777707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464651#discussion_r4086807171
X-GitHub-Login: wolfgangwalther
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

It's actually a full sentence. "we don't infrec" is meant to read as "we don't cause infinite recursion".
