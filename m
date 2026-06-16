From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: add support for hashed passwords
Date: Tue, 16 Jun 2026 10:03:33 +0000
Message-ID: <531729.rc3419805375@nixpkgs.nixlore.dev>
In-Reply-To: <531729.rc3410138778@nixpkgs.nixlore.dev>
References: <531729@nixpkgs.nixlore.dev> <531729.rc3410138778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531729#discussion_r3419805375
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -69,6 +69,17 @@ in
>        description = "Whether to open the firewall for the specified port.";
>      };
>  
> +    hashedPasswords = mkOption {

Added `true` as an example to give the suggestion that it is a good alternative setting for this option.

###### Did you know? Use of Gen-AI wastes alot of energy and is ethically questionable on top of that. Simply send your key points as is.
