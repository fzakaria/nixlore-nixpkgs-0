From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] folo: 0.6.3 -> 1.10.0; add nix-update-script
Date: Mon, 29 Jun 2026 15:52:30 +0000
Message-ID: <442838.rc3492993505@nixpkgs.nixlore.dev>
In-Reply-To: <442838.rc3488429388@nixpkgs.nixlore.dev>
References: <442838@nixpkgs.nixlore.dev> <442838.rc3488429388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442838#discussion_r3492993505
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
> @@ -67,6 +71,8 @@ stdenv.mkDerivation rec {
>  
>    dontCheckForBrokenSymlinks = true;
>  
> +  pnpmInstallFlags = [ "--shamefully-hoist" ];

Bumped pnpm to v11, had to add this back since the code is importing transitive deps.
