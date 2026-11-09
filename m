From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: change to pnpm 12
Date: Mon, 09 Nov 2026 20:28:37 +0000
Message-ID: <585658.rc4517611757@nixpkgs.nixlore.dev>
In-Reply-To: <585658.patch.cdc81bd370f9@nixpkgs.nixlore.dev>
References: <585658@nixpkgs.nixlore.dev> <585658.patch.cdc81bd370f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585658#discussion_r4517611757
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
>        src
>        ;
>      inherit pnpm;
> -    fetcherVersion = 4;
> +    fetcherVersion = 5;
>      hash = "sha256-HS8uZNepvDefjrsG3buVLFCVv7sHvazcwdpcT3EQ/78=";

The hash needs to be updated
