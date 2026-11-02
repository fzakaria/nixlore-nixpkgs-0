From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: 6.0.2 -> 6.0.3
Date: Mon, 02 Nov 2026 22:22:29 +0000
Message-ID: <582194.rc4448497562@nixpkgs.nixlore.dev>
In-Reply-To: <582194.rc4443260377@nixpkgs.nixlore.dev>
References: <582194@nixpkgs.nixlore.dev> <582194.rc4443260377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582194#discussion_r4448497562
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_12;
>      fetcherVersion = 4;
> -    hash = "sha256-xR/EF60lVBsITKgH7wCM2wHM46PFQevD51KfCENSUH4=";
> +    hash = "sha256-0FWTN4KeEkF5q2AFYqlWQ6UC210ia229VxZ7JQRKa0c=";

pnpm fetcher version 5 seems to fix the issue
