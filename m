From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: 2025.12.2 -> 2026.5.4
Date: Mon, 08 Jun 2026 06:53:05 +0000
Message-ID: <527568.rc3371294614@nixpkgs.nixlore.dev>
In-Reply-To: <527568.patch.56555753d53f@nixpkgs.nixlore.dev>
References: <527568@nixpkgs.nixlore.dev> <527568.patch.56555753d53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527568#discussion_r3371294614
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
> @@ -44,21 +48,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      inherit (finalAttrs)
>        pname
>        version
>        src
>        ;
> -    pnpm = pnpm_9;
> +    inherit pnpm;
>      fetcherVersion = 3;

We can try `fetcherVersion = 4;`
