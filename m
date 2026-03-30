From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] teams/radicle: init
Date: Mon, 30 Mar 2026 16:45:22 +0000
Message-ID: <503028.rc3010966280@nixpkgs.nixlore.dev>
In-Reply-To: <503028.patch.6422f90ca9ba@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev> <503028.patch.6422f90ca9ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028#discussion_r3010966280
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle-ci-broker.nix b/nixos/tests/radicle-ci-broker.nix
> @@ -16,7 +16,7 @@ in
>  
>  {
>    name = "radicle-ci-broker";
> -  meta.maintainers = with lib.maintainers; [ defelo ];
> +  meta.maintainers = lib.teams.radicle.members;

I think you can make this work with teams, rather than decomposing to members. @infinisil made these nixos stuff go.
