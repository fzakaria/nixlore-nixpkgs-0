From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] teams/radicle: init
Date: Mon, 30 Mar 2026 16:45:34 +0000
Message-ID: <503028.rc3010967207@nixpkgs.nixlore.dev>
In-Reply-To: <503028.patch.970a3308f078@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev> <503028.patch.970a3308f078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028#discussion_r3010967207
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
> @@ -63,13 +63,7 @@ in
> [...]
> -  meta = with pkgs.lib.maintainers; {
> -    maintainers = [
> -      defelo
> -      julm
> -      lorenzleutgeb
> -    ];
> -  };
> +  meta.maintainers = lib.teams.radicle.members;

same
