From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: move out of ocamlPackages
Date: Tue, 09 Dec 2025 16:04:41 +0000
Message-ID: <468883.rc2603322256@nixpkgs.nixlore.dev>
In-Reply-To: <468883.rc2603122006@nixpkgs.nixlore.dev>
References: <468883@nixpkgs.nixlore.dev> <468883.rc2603122006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468883#discussion_r2603322256
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1898,7 +1898,13 @@ with pkgs;
>  
>    inherit (ocamlPackages) dot-merlin-reader;
>  
> -  inherit (ocamlPackages) dune_2 dune_3 dune-release;
> +  inherit (ocamlPackages) dune-release;

idk sometimes its just annoying having to do `with pkgs; with ocamlPackages; [ ... ]` in my own projects

just another a very weird idea from me, feel free to ignore :)

overall the changes lgtm
