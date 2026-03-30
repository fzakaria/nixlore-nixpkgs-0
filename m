From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] teams/radicle: init
Date: Mon, 30 Mar 2026 16:51:43 +0000
Message-ID: <503028.rc3010999208@nixpkgs.nixlore.dev>
In-Reply-To: <503028.rc3010966280@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev> <503028.rc3010966280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028#discussion_r3010999208
X-GitHub-Login: Defelo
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

That's true for the NixOS modules (where we do set `meta.teams` already), but unfortunately not for the NixOS tests (see https://github.com/NixOS/nixpkgs/blob/539904d021e0afbdc41020aac8aba5c564208761/nixos/lib/testing/meta.nix I think)
