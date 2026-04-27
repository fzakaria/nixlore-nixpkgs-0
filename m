From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Mon, 27 Apr 2026 14:28:47 +0000
Message-ID: <512256.rc3148025126@nixpkgs.nixlore.dev>
In-Reply-To: <512256.rc3146172541@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev> <512256.rc3146172541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3148025126
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -360,7 +360,11 @@ let
>                throw ''
>                  ${baseMsg}
>  
> -                It seems as if you're trying to declare an option by placing it into `config' rather than `options'!
> +                It seems that your are providing `config` definitions in a module when no options are declared!
> +
> +                To resolve this, verify that:
> +                - The option is declared in `options', not only defined in `config'.

Well it occurs to me now I would have to fetch the nix version to get the right docs... yeah whatever I aint doing that today. Maybe in another PR.
