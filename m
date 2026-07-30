From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colibri2: init at 0.6
Date: Thu, 30 Jul 2026 08:59:23 +0000
Message-ID: <535648.rc3681380623@nixpkgs.nixlore.dev>
In-Reply-To: <535648.rc3681222125@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev> <535648.rc3681222125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648#discussion_r3681380623
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1494,6 +1494,8 @@ let
>  
>          ocaml_expat = callPackage ../development/ocaml-modules/expat { };
>  
> +        ocaml-flint = callPackage ../development/ocaml-modules/flint { };

Ok, figured it out
