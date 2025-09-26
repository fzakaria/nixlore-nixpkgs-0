From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2025.3 -> 2025.9
Date: Fri, 26 Sep 2025 19:09:11 +0000
Message-ID: <445572.rc2383256744@nixpkgs.nixlore.dev>
In-Reply-To: <445572.patch.b3df7133ede1@nixpkgs.nixlore.dev>
References: <445572@nixpkgs.nixlore.dev> <445572.patch.b3df7133ede1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445572#discussion_r2383256744
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-vpn/update.sh b/pkgs/by-name/mu/mullvad-vpn/update.sh
> @@ -30,7 +25,10 @@ MULLVAD_VER=$(curl -s https://api.mullvad.net/app/v1/releases/linux/2022.5 | jq
> [...]
>  
> +# update version in package.nix
>  sed -i "s/version = \".*\"/version = \"$MULLVAD_VER\"/" "$NIX_DRV"
>  
> +# update hashes
>  replace_sha "x86_64-linux" "$MULLVAD_LINUX_X64_SHA256"
>  replace_sha "aarch64-linux" "$MULLVAD_LINUX_AARCH64_SHA256"
> +replace_sha "aarch64-linux" "$MULLVAD_LINUX_AARCH64_SHA256"

Why twice?
