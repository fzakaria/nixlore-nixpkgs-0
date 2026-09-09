From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.new_feature: 610.57.04 -> 615.71.09
Date: Wed, 09 Sep 2026 16:48:56 +0000
Message-ID: <561660.rc3970939559@nixpkgs.nixlore.dev>
In-Reply-To: <561660.patch.7ee46d2cd793@nixpkgs.nixlore.dev>
References: <561660@nixpkgs.nixlore.dev> <561660.patch.7ee46d2cd793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561660#discussion_r3970939559
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -80,12 +80,12 @@ rec {
> [...]
> -    sha256_aarch64 = "sha256-QCefrMBCmpOwuOyXv1k5Gj0iB2CYlPgnG3JToUw/j54=";
> -    openSha256 = "sha256-rQHOOOY4KL92Ww3KDwh+j4eGU7oNAH8LutZC5wmFnPo=";
> -    settingsSha256 = "sha256-ZEMo8I8Zc2Tq6RVDNYpAH+f094dUaZiBqO+5f6lIjRI=";
> -    persistencedSha256 = "sha256-aXmD2VY1RLlgAnlHhOUMWzvMyhI6JTClcFLm4imF/mA=";
> +    version = "615.71.09";
> +    sha256_64bit = "sha256-zc7tIrvrYSSNGm3qvCWWZz46ZQFpjucayNL9wo87cP4=";
> +    sha256_aarch64 = "sha256-IbekQhE7cFfmnPZaLY9NDYcF7CoNZ+2Qb7sRd4EOgWM=";
> +    openSha256 = "sha256-1YJjsanE+6pwXGRb1oDTRei59LP9e/vReCiH+waJ9JE=";

- [ ] This hash needs to be updated with the one from the github mirror, since it differs from the CDN
