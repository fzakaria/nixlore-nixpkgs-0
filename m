From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sniffnet: 1.3.2 -> 1.4.1
Date: Mon, 15 Sep 2025 10:34:26 +0000
Message-ID: <443116.rc2348565114@nixpkgs.nixlore.dev>
In-Reply-To: <443116.patch.8907f31de0eb@nixpkgs.nixlore.dev>
References: <443116@nixpkgs.nixlore.dev> <443116.patch.8907f31de0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443116#discussion_r2348565114
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sniffnet/package.nix b/pkgs/by-name/sn/sniffnet/package.nix
> @@ -75,15 +84,21 @@ rustPlatform.buildRustPackage rec {
> [...]
>      homepage = "https://github.com/gyulyvgc/sniffnet";
> -    changelog = "https://github.com/gyulyvgc/sniffnet/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/gyulyvgc/sniffnet/blob/v${finalAttrs.version}/CHANGELOG.md";
>      license = with lib.licenses; [
>        mit # or
>        asl20
>      ];
>      maintainers = with lib.maintainers; [ figsoda ];

Could you also add the NGI team to the maintainers, please? Since it's an [NGI project](https://nlnet.nl/project/Sniffnet/).
