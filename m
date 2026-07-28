From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Tue, 28 Jul 2026 15:32:45 +0000
Message-ID: <541149.rc3666927453@nixpkgs.nixlore.dev>
In-Reply-To: <541149.patch.71fc318ebca9@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.patch.71fc318ebca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3666927453
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/private-relay.nix b/nixos/tests/syncthing/private-relay.nix
> @@ -0,0 +1,34 @@
> +{ lib, pkgs, ... }:
> +let
> +  tokenFile = toString (pkgs.writeText "syncthing-relay-token" "private_token");
> +in
> +{
> +  name = "syncthing-private-relay";
> +  meta.maintainers = [ ];

Should this specifically declare @Sighery as maintainer or should the general Syncthing maintainers

https://github.com/NixOS/nixpkgs/blob/b540458d8d4e01d014cae11fa43b498fbccfb4b6/pkgs/by-name/sy/syncthing/package.nix#L120-L125

be duplicated?
