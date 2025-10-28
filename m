From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] canaille: 0.0.74 -> 0.2.1
Date: Tue, 28 Oct 2025 13:00:50 +0000
Message-ID: <456442.rc2469492518@nixpkgs.nixlore.dev>
In-Reply-To: <456442.patch.1d88e96ad652@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev> <456442.patch.1d88e96ad652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442#discussion_r2469492518
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -1,18 +1,17 @@
> [...]
> -  fetchpatch,
>    openldap,
>    nixosTests,
>  }:
>  
>  let
> -  python = python3;
> +  python = python312;

What blocks Python 3.13?
