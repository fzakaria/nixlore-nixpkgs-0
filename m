From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacu: 1.6.2 -> 1.7.0, drop sqlalchemy v1.4
Date: Sat, 18 Jul 2026 15:50:08 +0000
Message-ID: <543083.rc3608673138@nixpkgs.nixlore.dev>
In-Reply-To: <543083.patch.1d2211050751@nixpkgs.nixlore.dev>
References: <543083@nixpkgs.nixlore.dev> <543083.patch.1d2211050751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543083#discussion_r3608673138
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pacu/package.nix b/pkgs/by-name/pa/pacu/package.nix
> @@ -6,27 +6,23 @@
> [...]
>  
>  let
> -  python = python3.override {
> -    self = python;
> -    packageOverrides = self: super: { sqlalchemy = super.sqlalchemy_1_4; };
> -  };
> +  python = python3;
>  in

Can be removed as well.
