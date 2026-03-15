From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Sun, 15 Mar 2026 12:18:06 +0000
Message-ID: <485453.rc2936667938@nixpkgs.nixlore.dev>
In-Reply-To: <485453.rc2935956763@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.rc2935956763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2936667938
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/secrets.nix b/lib/contracts/secrets.nix
> @@ -0,0 +1,97 @@
> +{ lib }:
> +let
> +  inherit (lib) mkOption;
> +  inherit (lib.types) listOf submodule str;
> +in
> +{
> +  mkConsumerOptions =

I really like this approach. It even works when building the docs! Seems like we’re in to something now.
