From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Sat, 07 Nov 2026 00:07:38 +0000
Message-ID: <583840.rc4498950229@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4498950229
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/aliases.nix b/pkgs/servers/home-assistant/custom-components/aliases.nix
> @@ -0,0 +1,7 @@
> +# Removed or renamed home-assistant custom components
> +
> +_self: {
> +  # keep-sorted start case=no numeric=yes block=yes
> +  volkswagencarnet = throw "home-assistant-custom-lovelace-modules.volkswagencarnet has been removed because it is broken. See <https://github.com/robinostlund/homeassistant-volkswagencarnet/issues/989> for more details."; # Added 2026-11-06

This should be part of [843020b](https://github.com/NixOS/nixpkgs/pull/583840/commits/843020b52d8f129265aadaf4a54f4913e4576fb4).
