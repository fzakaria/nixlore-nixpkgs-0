From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: pnpm_10_29_2 -> pnpm_10
Date: Thu, 02 Jul 2026 09:05:06 +0000
Message-ID: <537731.rc3511790461@nixpkgs.nixlore.dev>
In-Reply-To: <537731.patch.7bde67053f77@nixpkgs.nixlore.dev>
References: <537731@nixpkgs.nixlore.dev> <537731.patch.7bde67053f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537731#discussion_r3511790461
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>        src
>        sourceRoot
>        ;
> -    pnpm = pnpm_10_29_2;
> +    pnpm = pnpm_10;
>      fetcherVersion = 3;

Can you update `fetcherVersion` to 4?
