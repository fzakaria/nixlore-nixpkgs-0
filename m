From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Mon, 16 Mar 2026 21:24:56 +0000
Message-ID: <500513.rc2943055197@nixpkgs.nixlore.dev>
In-Reply-To: <500513.patch.d8a7f344d2d9@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.patch.d8a7f344d2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2943055197
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -25,55 +25,60 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  ];
> +
> +  # Remove after ntpd-rs > 1.7.1
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/pendulum-project/ntpd-rs/commit/1df0cc959248612faf705f2fd69f53057fd0372e.patch";
> +      sha256 = "sha256-2Yicq8P4TQJbhOSOVOXGmVAWEJdsDdaXKiQX40Z/oZY=";
> +    })

Perhaps a comment would be nice ? With a link to the PR and/or issue ?
