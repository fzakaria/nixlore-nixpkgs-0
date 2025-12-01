From: "MasterEvarior" <MasterEvarior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harper: 0.71.0 -> 1.0.0
Date: Mon, 01 Dec 2025 11:22:33 +0000
Message-ID: <461668.rc2576680688@nixpkgs.nixlore.dev>
In-Reply-To: <461668.rc2575543244@nixpkgs.nixlore.dev>
References: <461668@nixpkgs.nixlore.dev> <461668.rc2575543244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461668#discussion_r2576680688
X-GitHub-Login: MasterEvarior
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

The VS code extensions is dependant on the `harper` package itself, because it needs an executable. I think the hash simply needs to be updated to `sha256-Mu1l/3twbdpqIV8ePNfR7No23Ib/8hkB2CfE59BZP9M=` then everything should be fine.
