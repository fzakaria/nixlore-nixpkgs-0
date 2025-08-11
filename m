From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 11 Aug 2025 09:21:12 +0000
Message-ID: <432529.rc2266123724@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2265433429@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2265433429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2266123724
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
> @@ -0,0 +1,154 @@
> +{ lib, ... }:
> +let
> +  inherit (lib) mkOption;
> +  inherit (lib.types) attrs attrsOf functionTo submodule listOf str deferredModule optionType;
> +in
> +{

I was assuming adding it to `module-list.nix` is enough?
