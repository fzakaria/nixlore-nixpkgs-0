From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Tue, 21 Oct 2025 19:09:01 +0000
Message-ID: <451447.rc2449429449@nixpkgs.nixlore.dev>
In-Reply-To: <451447@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#discussion_r2449429449
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -183,6 +183,7 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = {
> +    broken = true;

only itk_5_2 broken. cc @bcdarwin can we drop itk_5_2 and ezminc(this project is archived and mirgrated).
