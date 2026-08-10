From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.3.2 -> 4.4.0, biblesync 2.1.0 -> 2.2.0
Date: Mon, 10 Aug 2026 02:21:48 +0000
Message-ID: <548658.rc3746181356@nixpkgs.nixlore.dev>
In-Reply-To: <548658.rc3730857601@nixpkgs.nixlore.dev>
References: <548658@nixpkgs.nixlore.dev> <548658.rc3730857601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548658#discussion_r3746181356
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biblesync/package.nix b/pkgs/by-name/bi/biblesync/package.nix
> @@ -49,6 +40,5 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = lib.licenses.publicDomain;
>      maintainers = [ ];
> -    platforms = lib.platforms.linux;

Added platforms back in as `all` and rebased on latest `master`.
