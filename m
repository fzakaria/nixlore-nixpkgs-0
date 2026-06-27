From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tradicted-trading-journal: init at 1.0.0
Date: Sat, 27 Jun 2026 23:49:54 +0000
Message-ID: <528742.rc3487018254@nixpkgs.nixlore.dev>
In-Reply-To: <528742.patch.c2e1cb41ba7c@nixpkgs.nixlore.dev>
References: <528742@nixpkgs.nixlore.dev> <528742.patch.c2e1cb41ba7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528742#discussion_r3487018254
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tradicted-trading-journal/package.nix b/pkgs/by-name/tr/tradicted-trading-journal/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  fetchurl,
> +}:
> +
> +appimageTools.wrapType2 {
> +  pname = "tradicted-trading-journal";
> +  version = "1.0.0";
> +
> +  src = fetchurl {

Would it be feasible to do a source build here?
