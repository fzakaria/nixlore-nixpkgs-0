From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Tue, 28 Jul 2026 17:40:17 +0000
Message-ID: <541149.rc3667878723@nixpkgs.nixlore.dev>
In-Reply-To: <541149.rc3666927453@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.rc3666927453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3667878723
X-GitHub-Login: Sighery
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

I don't know, it's my first time writing a Nix module, and my first time contributing to Nixpkgs, so I don't know what's best practice. However, I would ask that if you're not sure of a change, then don't add it into a "Request changes" block. Add it as a separate review or comment that won't block the PR.
