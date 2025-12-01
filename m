From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harper: 0.71.0 -> 1.0.0
Date: Mon, 01 Dec 2025 16:35:06 +0000
Message-ID: <461668.rc2577811009@nixpkgs.nixlore.dev>
In-Reply-To: <461668.rc2575543244@nixpkgs.nixlore.dev>
References: <461668@nixpkgs.nixlore.dev> <461668.rc2575543244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461668#discussion_r2577811009
X-GitHub-Login: ddogfoodd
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

Sorry, not sure what happened there, I could have sworn I empied the hash and copied the one `nix-build` suggested. Now that I do it again on another device, I get the one you suggest.
