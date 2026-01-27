From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: init at 0.1.1-beta
Date: Tue, 27 Jan 2026 14:55:45 +0000
Message-ID: <484301.rc2732420673@nixpkgs.nixlore.dev>
In-Reply-To: <484301.rc2732229757@nixpkgs.nixlore.dev>
References: <484301@nixpkgs.nixlore.dev> <484301.rc2732229757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484301#discussion_r2732420673
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    python3Packages.pygments
> +  ];
> +
> +  buildInputs = [
> +    coreutils
> +    nix-prefetch-darcs
> +    nix-prefetch-git
> +    nix-prefetch-pijul

It this time I don’t yet have end-to-end where this matters. I should move it, yes.
