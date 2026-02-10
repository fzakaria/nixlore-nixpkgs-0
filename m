From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Tue, 10 Feb 2026 17:06:37 +0000
Message-ID: <486412.rc2789203759@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2784653787@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2784653787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2789203759
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  pnpm_10,
> +  wails,
> +  pnpmConfigHook,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +}:
> +
> +buildGoModule rec {

Done
