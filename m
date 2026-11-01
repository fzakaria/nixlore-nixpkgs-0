From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 20:03:33 +0000
Message-ID: <581583.rc4437135980@nixpkgs.nixlore.dev>
In-Reply-To: <581583.rc4436754334@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.rc4436754334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4437135980
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bic/package.nix b/pkgs/by-name/bi/bic/package.nix
> @@ -58,7 +58,5 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/hexagonal-sun/bic";
>      platforms = lib.platforms.unix;
>      maintainers = with lib.maintainers; [ hexagonal-sun ];
> -    # never built on aarch64-darwin since first introduction in nixpkgs
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;

This package was broken as part of a much larger batch, 9833d56c2483c3635339b1636dee61b52e3378fc.
