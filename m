From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: migrate to by-name
Date: Tue, 17 Mar 2026 16:10:12 +0000
Message-ID: <498357.rc2947923659@nixpkgs.nixlore.dev>
In-Reply-To: <498357@nixpkgs.nixlore.dev>
References: <498357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498357#discussion_r2947923659
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alfred/package.nix b/pkgs/by-name/al/alfred/package.nix
> @@ -8,17 +8,13 @@
>    libnl,
>  }:
>  
> -let
> -  cfg = import ./version.nix;

You're breaking the update instructions.   I assume all packages in `batman-adv` need to be updated in lockstep. Which you break with breaking these up in separate packages
