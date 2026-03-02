From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix static and cross
Date: Mon, 02 Mar 2026 13:38:03 +0000
Message-ID: <495140.rc2872508635@nixpkgs.nixlore.dev>
In-Reply-To: <495140.rc2872498925@nixpkgs.nixlore.dev>
References: <495140@nixpkgs.nixlore.dev> <495140.rc2872498925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495140#discussion_r2872508635
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
> @@ -134,8 +134,6 @@ stdenv.mkDerivation (finalAttrs: {
>        # apache-orc looks for things in caps
>        LZ4_ROOT = lz4;
>        ZSTD_ROOT = zstd.dev;
> -    }
> -    // lib.optionalAttrs finalAttrs.doInstallCheck {

Ideally yes, but https://github.com/NixOS/nixpkgs/pull/489960#issuecomment-3904218972 .
