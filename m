From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add entry management
Date: Tue, 29 Sep 2026 20:23:53 +0000
Message-ID: <568179.rc4137953919@nixpkgs.nixlore.dev>
In-Reply-To: <568179.patch.feb3f3191572@nixpkgs.nixlore.dev>
References: <568179@nixpkgs.nixlore.dev> <568179.patch.feb3f3191572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568179#discussion_r4137953919
X-GitHub-Login: adamcstephens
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

I don't love this option name. Upstream calls them `migrations`, would it be too confusing to name it that? Or maybe `entryManagement.migrations` ?
