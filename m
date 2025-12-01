From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harper: 0.71.0 -> 1.0.0
Date: Mon, 01 Dec 2025 03:59:37 +0000
Message-ID: <461668.rc2575543244@nixpkgs.nixlore.dev>
In-Reply-To: <461668.patch.b2759ab0ed18@nixpkgs.nixlore.dev>
References: <461668@nixpkgs.nixlore.dev> <461668.patch.b2759ab0ed18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461668#discussion_r2575543244
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
> @@ -13,7 +13,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
>      name = "harper";
>      publisher = "elijah-potter";
>      version = harper.version;
> -    hash = "sha256-ldXQKAJX8YQVjtGjKRom14fNuA6ZwDwpPusbjS+4G+I=";
> +    hash = "sha256-XaJOjjAQb9byzKUyFElS3HMeLv7JuCmvy8WVFjrdcWA=";

```
error: hash mismatch in fixed-output derivation '/nix/store/d15r4b057qajglsllmlwihn293m6gx57-elijah-potter-harper.zip.drv':
         specified: sha256-XaJOjjAQb9byzKUyFElS3HMeLv7JuCmvy8WVFjrdcWA=
            got:    sha256-Mu1l/3twbdpqIV8ePNfR7No23Ib/8hkB2CfE59BZP9M=
```

The hash is unstable?
