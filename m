From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: declarative resource management
Date: Fri, 23 Jan 2026 04:29:35 +0000
Message-ID: <445279.rc2719548124@nixpkgs.nixlore.dev>
In-Reply-To: <445279.patch.17315e63f896@nixpkgs.nixlore.dev>
References: <445279@nixpkgs.nixlore.dev> <445279.patch.17315e63f896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445279#discussion_r2719548124
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -48,13 +50,35 @@ in
> [...]
> 
>        # provide path to file to keep secrets out of the nix store
>        environmentFile = lib.mkOption {
>          type = with lib.types; nullOr path;
>          default = null;
>          description = ''
> -          Path to a file containing sensitive environment variables for Newt. See <https://docs.fossorial.io/Newt/overview#cli-args>
> +          Path to a file containing sensitive environment variables for Newt. See https://docs.pangolin.net/#cli-args

The only documentation for this is the github repo, it seems. The link goes nowhere.
