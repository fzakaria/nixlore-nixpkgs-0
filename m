From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fix spelling typos in docs and module comments
Date: Mon, 02 Mar 2026 00:53:15 +0000
Message-ID: <495442.rc2870090598@nixpkgs.nixlore.dev>
In-Reply-To: <495442.rc2870089105@nixpkgs.nixlore.dev>
References: <495442@nixpkgs.nixlore.dev> <495442.rc2870089105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495442#discussion_r2870090598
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

https://github.com/NixOS/nixpkgs/commit/477dce3b9aac488fd61c1ea22fda1ceb2a71963f
