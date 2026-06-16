From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: add support for hashed passwords
Date: Tue, 16 Jun 2026 10:01:52 +0000
Message-ID: <531729.rc3419793108@nixpkgs.nixlore.dev>
In-Reply-To: <531729.rc3410137893@nixpkgs.nixlore.dev>
References: <531729@nixpkgs.nixlore.dev> <531729.rc3410137893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531729#discussion_r3419793108
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.md b/nixos/modules/services/misc/anki-sync-server.md
> @@ -42,6 +42,32 @@ Here, `passwordFile` is the path to a file containing just the password in
>  plaintext. Make sure to set permissions to make this file unreadable to any
>  user besides root.
>  
> +To avoid using plaintext passwords you can enable hashed passwords:
> +(If your `stateVersion ≥ 26.11` this is enabled by default)
> +```nix
> +{
> +  services.anki-sync-server =

Fixed after running nix fmt, i will add that to my future workflow by default.

###### Did you know? Use of Gen-AI wastes alot of energy and is ethically questionable on top of that. Simply send your key points as is.
