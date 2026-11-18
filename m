From: "markasoftware" <markasoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zingo-pc: init at 2.0.28-204
Date: Wed, 18 Nov 2026 18:18:42 +0000
Message-ID: <541239.rc4618770617@nixpkgs.nixlore.dev>
In-Reply-To: <541239.rc4566559473@nixpkgs.nixlore.dev>
References: <541239@nixpkgs.nixlore.dev> <541239.rc4566559473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541239#discussion_r4618770617
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zingo-pc/package.nix b/pkgs/by-name/zi/zingo-pc/package.nix
> @@ -0,0 +1,192 @@
> +{
> +  lib,
> +  stdenv,
> +  rustPlatform,
> +  nodejs,
> +  electron_40,

updated to electron 44. Upstream still pins electron 40 but the app seems to work ok with 44.
