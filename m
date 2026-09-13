From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sngrep: fix CVE-2026-90558
Date: Sun, 13 Sep 2026 20:39:29 +0000
Message-ID: <562971.rc4000817623@nixpkgs.nixlore.dev>
In-Reply-To: <562971.rc4000783755@nixpkgs.nixlore.dev>
References: <562971@nixpkgs.nixlore.dev> <562971.rc4000783755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562971#discussion_r4000817623
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
> @@ -46,6 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    patches = [
> +    # TODO: Remove this patch when updating to version 1.8.5
> +    (fetchpatch2 {

Done. Thanks.
