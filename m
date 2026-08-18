From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 18 Aug 2026 09:37:58 +0000
Message-ID: <552984.rc3802860747@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3802860747
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  nix-update-script,
> +  nodejs_22,
> +  sqlite,
> +  ffmpeg,
> +  yt-dlp,
> +}:
> +
> +buildNpmPackage (finalAttrs: {

Maybe this script should be wrapped with deps and added to `$out/bin`?

https://github.com/lklynet/aurral/blob/main/backend/scripts/resetAdminPassword.js
