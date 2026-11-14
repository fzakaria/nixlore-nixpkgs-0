From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 26.05] matrix-hookshot: 7.6.0 -> 7.6.2
Date: Sat, 14 Nov 2026 08:05:13 +0000
Message-ID: <587069.rc4572449140@nixpkgs.nixlore.dev>
In-Reply-To: <587069.rc4567426318@nixpkgs.nixlore.dev>
References: <587069@nixpkgs.nixlore.dev> <587069.rc4567426318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587069#discussion_r4572449140
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
> @@ -70,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
>      cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
>        node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.6.6/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
>      chmod -R a+rwx node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.6.6/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    rm -rf node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.7.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
> +      node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.7.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    chmod -R a+rwx node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.7.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs

I'll keep it in mind for the next update, it's not something for a backport, IMO.
