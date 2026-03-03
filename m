From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fix spelling typos in docs and module comments
Date: Tue, 03 Mar 2026 04:30:40 +0000
Message-ID: <495442.rc2876029583@nixpkgs.nixlore.dev>
In-Reply-To: <495442.rc2870089105@nixpkgs.nixlore.dev>
References: <495442@nixpkgs.nixlore.dev> <495442.rc2870089105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495442#discussion_r2876029583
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

I created https://github.com/NixOS/nixpkgs/pull/496085 as a fix.  PTAL
