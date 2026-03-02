From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fix spelling typos in docs and module comments
Date: Mon, 02 Mar 2026 00:52:06 +0000
Message-ID: <495442.rc2870089105@nixpkgs.nixlore.dev>
In-Reply-To: <495442.patch.41f5e21d81de@nixpkgs.nixlore.dev>
References: <495442@nixpkgs.nixlore.dev> <495442.patch.41f5e21d81de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495442#discussion_r2870089105
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -15,12 +15,12 @@ in
> [...]
> -      [ "services" "kavita" "ipAdresses" ]
> +      [ "services" "kavita" "ipAddresses" ]
>        [ "services" "kavita" "settings" "IpAddresses" ]
>        (
>          config:
>          let
> -          value = lib.getAttrFromPath [ "services" "kavita" "ipAdresses" ] config;
> +          value = lib.getAttrFromPath [ "services" "kavita" "ipAddresses" ] config;

This typo should not be "fixed".  Also applies to the related "fix" in `‎nixos/doc/manual/release-notes/rl-2405.section.md`. The Devil is in the Details.

cc @philiptaron
