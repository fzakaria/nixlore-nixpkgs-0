From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 20:44:02 +0000
Message-ID: <432529.rc2265433429@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.f2f49e34d0de@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.f2f49e34d0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265433429
X-GitHub-Login: roberth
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

Does this get loaded into NixOS itself (`_class = "nixos";`), or `evalModules`, or anywhere?
