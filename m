From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-hookshot: 7.6.1 -> 7.6.2
Date: Wed, 11 Nov 2026 21:10:54 +0000
Message-ID: <586881.rc4543236397@nixpkgs.nixlore.dev>
In-Reply-To: <586881.rc4543203262@nixpkgs.nixlore.dev>
References: <586881@nixpkgs.nixlore.dev> <586881.rc4543203262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586881#discussion_r4543236397
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
> @@ -74,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
>      cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
>        node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.6.6/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
>      chmod -R a+rwx node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.6.6/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    rm -rf node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.7.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs

(it was the same in the upgrade to 7.5.0: https://github.com/nixos/nixpkgs/commit/e5dcbf69443dd54074bb593fd635205a9c9cf5d5)
