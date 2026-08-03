From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: 4.13.1 -> 4.16.0
Date: Mon, 03 Aug 2026 21:17:35 +0000
Message-ID: <548928.rc3707746609@nixpkgs.nixlore.dev>
In-Reply-To: <548928.rc3707728849@nixpkgs.nixlore.dev>
References: <548928@nixpkgs.nixlore.dev> <548928.rc3707728849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548928#discussion_r3707746609
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
> @@ -30,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      openssl
>      (libevent.override { inherit openssl; })

What is it even doing?
