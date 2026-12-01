From: "lapo-luchini" <lapo-luchini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcommander: init at 6.1.0
Date: Tue, 01 Dec 2026 08:35:46 +0000
Message-ID: <574321.rc4751276377@nixpkgs.nixlore.dev>
In-Reply-To: <574321.rc4688842148@nixpkgs.nixlore.dev>
References: <574321@nixpkgs.nixlore.dev> <574321.rc4688842148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574321#discussion_r4751276377
X-GitHub-Login: lapo-luchini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcommander/package.nix b/pkgs/by-name/mc/mcommander/package.nix
> @@ -0,0 +1,86 @@
> +# mcommander (mc6): fork of GNU Midnight Commander by blue-panels.
> +# Built from the upstream release tarball, which is already bootstrapped
> +# (has configure + mc-version.h).

I'm now using `fetchFromGitHub`.
