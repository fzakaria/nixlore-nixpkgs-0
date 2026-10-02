From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Fri, 02 Oct 2026 23:13:35 +0000
Message-ID: <519655.rc4170585425@nixpkgs.nixlore.dev>
In-Reply-To: <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r4170585425
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -43,6 +135,52 @@ in
> [...]
> +        '';
> +        example = {
> +          general = {
> +            instance_name = "NixOS Bazarr";
> +            port = 12345;
> +          };
> +          auth.apikey._secret = "/run/secrets/bazarr-apikey";
> +        };

Would be nice to have the `_secret` list example here as well :)
