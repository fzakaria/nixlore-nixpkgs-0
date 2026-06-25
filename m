From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:16:45 +0000
Message-ID: <535307.rc3475917227@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3475917227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freescout/integration.nix b/nixos/tests/freescout/integration.nix
> @@ -0,0 +1,212 @@
> [...]
> +# - Create mailbox, configured for sending and receiving
> +# - Test if receiving, sending and notifications work
> +{ pkgs, lib, ... }:
> +
> +let
> +  mailDomain = "freemail.local";
> +  freescoutDomain = "freescout.local";
> +  sendInitial = pkgs.writeScriptBin "send-initial" ''

Please use writeShellScriptBin
