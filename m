From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add entry management
Date: Wed, 30 Sep 2026 06:28:35 +0000
Message-ID: <568179.rc4141449780@nixpkgs.nixlore.dev>
In-Reply-To: <568179.rc4137953919@nixpkgs.nixlore.dev>
References: <568179@nixpkgs.nixlore.dev> <568179.rc4137953919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568179#discussion_r4141449780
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

I asked Firstyear (one of the developers) on their Matrix, and he advised me to stick with the names from the documentation

**Firstyear**:
> Stick to what the docs call it, makes it easier for everyone to follow and look up in future.
> so call it entry management.
