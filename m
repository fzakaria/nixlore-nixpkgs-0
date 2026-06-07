From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn (darwin): 6.4.0 -> 6.5.0
Date: Sun, 07 Jun 2026 08:55:02 +0000
Message-ID: <528944.rc3369043922@nixpkgs.nixlore.dev>
In-Reply-To: <528944.patch.a322b0e7aee9@nixpkgs.nixlore.dev>
References: <528944@nixpkgs.nixlore.dev> <528944.patch.a322b0e7aee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528944#discussion_r3369043922
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/darwin.nix b/pkgs/by-name/pr/proton-vpn/darwin.nix
> @@ -8,13 +8,15 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/ProtonVPN/ios-mac-app/releases/download/mac%2F${finalAttrs.version}/ProtonVPN_mac_v${finalAttrs.version}.dmg";
> -    hash = "sha256-F5NS7NNqxNJcl7gFaqWtWxBxBbV6Btp7cyyDpegEGLQ=";
> +    hash = "sha256-lB44pIA5AxdcYQ/iccWcqJDOrQkVLRVl0vy1HuPPl8o=";
>    };
>  
> +  __structuredAttrs = true;
> +

```suggestion
  __structuredAttrs = true;
  strictDeps = true;

```
