From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: remove entry from all-packages
Date: Wed, 10 Dec 2025 20:12:37 +0000
Message-ID: <468932.rc2608073605@nixpkgs.nixlore.dev>
In-Reply-To: <468932.patch.93101b340bde@nixpkgs.nixlore.dev>
References: <468932@nixpkgs.nixlore.dev> <468932.patch.93101b340bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468932#discussion_r2608073605
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
> @@ -50,6 +50,8 @@
>  }:
>  
>  let
> +  nix = nixVersions.nix_2_32;

I wonder whether this changes wrt splicing. Otherwise LGTM.
