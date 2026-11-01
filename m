From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 20:09:02 +0000
Message-ID: <581583.rc4437152650@nixpkgs.nixlore.dev>
In-Reply-To: <581583.rc4436765226@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.rc4436765226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4437152650
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
> @@ -82,7 +82,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2;
>      platforms = with lib.platforms; linux ++ darwin;
>      maintainers = [ ];
> -    # never built on aarch64-darwin since first introduction in nixpkgs
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;

Also initially broken in a batch, 9833d56c2483c3635339b1636dee61b52e3378fc.
