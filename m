From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.frama-c-lreplay: init at 0.1.1
Date: Mon, 22 Dec 2025 13:55:30 +0000
Message-ID: <471626.rc2639957077@nixpkgs.nixlore.dev>
In-Reply-To: <471626.rc2631537536@nixpkgs.nixlore.dev>
References: <471626@nixpkgs.nixlore.dev> <471626.rc2631537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471626#discussion_r2639957077
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -653,6 +653,8 @@ let
>  
>          frama-c-lannotate = callPackage ../development/ocaml-modules/frama-c-lannotate { };
>  
> +        frama-c-lreplay = callPackage ../development/ocaml-modules/frama-c-lreplay { };

I was not sure about it, I personally find upstream's inconsistency more confusing but I understand it may be more surprising to differ from what people are used too. Fixed.
