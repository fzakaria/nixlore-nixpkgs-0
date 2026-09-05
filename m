From: "wgledbetter" <wgledbetter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: add option for tunnel type
Date: Sat, 05 Sep 2026 14:22:23 +0000
Message-ID: <560212.rc3940900861@nixpkgs.nixlore.dev>
In-Reply-To: <560212.patch.f08d024d99e9@nixpkgs.nixlore.dev>
References: <560212@nixpkgs.nixlore.dev> <560212.patch.f08d024d99e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560212#discussion_r3940900861
X-GitHub-Login: wgledbetter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -289,6 +297,14 @@ in
>            types.submodule {
>              inherit freeformType;
>              options = {
> +              type = lib.mkOption {
> +                type = types.str;

Could this be a `types.enum [ "client" "socks" "httpproxy" "udpclient" ]`?
