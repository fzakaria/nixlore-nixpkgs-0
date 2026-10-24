From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.rmlint: fix build
Date: Sat, 24 Oct 2026 04:31:26 +0000
Message-ID: <577125.rc4365990170@nixpkgs.nixlore.dev>
In-Reply-To: <577125.rc4365820826@nixpkgs.nixlore.dev>
References: <577125@nixpkgs.nixlore.dev> <577125.rc4365820826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577125#discussion_r4365990170
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      pkg-config
> -    python3.pkgs.sphinx
> +    buildPackages.python3.pkgs.sphinx

Yes, it does. Updated.
