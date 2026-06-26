From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Fri, 26 Jun 2026 01:26:29 +0000
Message-ID: <535399.rc3478654935@nixpkgs.nixlore.dev>
In-Reply-To: <535399.rc3478587554@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.rc3478587554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3478654935
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -70,6 +63,7 @@ buildNpmPackage rec {
>    '';
>  
>    nodejs = nodejs_22;
> +  electron = electron_41;

I see, thanks, I assumed that if someone were to want to override both the electron version and something in the drv, they would have to call both functions so I moved it inside to not have have that happen.
