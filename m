From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: 6.5.0 -> 6.5.1
Date: Fri, 10 Jul 2026 09:06:56 +0000
Message-ID: <539399.rc3557703415@nixpkgs.nixlore.dev>
In-Reply-To: <539399.rc3542049387@nixpkgs.nixlore.dev>
References: <539399@nixpkgs.nixlore.dev> <539399.rc3542049387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539399#discussion_r3557703415
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/darwin.nix b/pkgs/by-name/pr/proton-vpn/darwin.nix
> @@ -31,15 +35,52 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +        --system=aarch64-darwin \
> +        --file=./pkgs/by-name/pr/proton-vpn/darwin.nix
> +    '';
> +  });
>  
>    meta = meta // {
> -    changelog = "https://github.com/ProtonVPN/ios-mac-app/releases/tag/mac%2F${finalAttrs.version}";
> +    changelog = "https://protonvpn.com/support/macos-vpn-change-log/";

Could you remove that? Not sure if there even is a changelog.
