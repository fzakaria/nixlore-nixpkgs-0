From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add entry management
Date: Wed, 30 Sep 2026 05:59:56 +0000
Message-ID: <568179.rc4141264506@nixpkgs.nixlore.dev>
In-Reply-To: <568179.rc4137953919@nixpkgs.nixlore.dev>
References: <568179@nixpkgs.nixlore.dev> <568179.rc4137953919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568179#discussion_r4141264506
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -293,6 +296,37 @@ in
>      };
>  
>      server.enable = mkEnableOption "the Kanidm server";
> +
> +    server.entryManagement = mkOption {

I'm not a big fan of the name either, but I thought the official name was "Entry Management" based on the title on the website, but yeah, "migrations" would sound nicer.

I'm going to ask on their Matrix to find out what the official name is
