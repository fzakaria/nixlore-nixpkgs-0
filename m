From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Tue, 21 Oct 2025 23:57:24 +0000
Message-ID: <451447.rc2449999781@nixpkgs.nixlore.dev>
In-Reply-To: <451447.rc2449429449@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev> <451447.rc2449429449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#discussion_r2449999781
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -183,6 +183,7 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = {
> +    broken = true;

I've removed this from the PR, then. Thanks for noticing.
