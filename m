From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Mon, 16 Mar 2026 03:53:34 +0000
Message-ID: <485453.rc2938009169@nixpkgs.nixlore.dev>
In-Reply-To: <485453.rc2935956763@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.rc2935956763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2938009169
X-GitHub-Login: KiaraGrouwstra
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

filed at #500287 for feedback
