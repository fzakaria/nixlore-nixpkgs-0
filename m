From: "satoqz" <satoqz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbao: 2.6.2 -> 2.7.0, openbaoPlugins: init, nixos/openbao: add plugins option
Date: Mon, 14 Sep 2026 13:02:50 +0000
Message-ID: <562994.rc4005442666@nixpkgs.nixlore.dev>
In-Reply-To: <562994.patch.8e42bbf260dc@nixpkgs.nixlore.dev>
References: <562994@nixpkgs.nixlore.dev> <562994.patch.8e42bbf260dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562994#discussion_r4005442666
X-GitHub-Login: satoqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix b/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-8hmws5BlE9nHYR2zPku0iavF57Q0IdH/Hobrmg0lNVU=";
> +
> +  meta = {
> +    description = "OpenBao KMS plugin for Auto Unseal and External Keys via PKCS#11";
> +    maintainers = with lib.maintainers; [ kranzes ];
> +    platforms = lib.platforms.linux;

It works and is tested on darwin FWIW, we just don't provide builds upstream.
