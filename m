From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: remove python dependency
Date: Mon, 22 Dec 2025 06:08:47 +0000
Message-ID: <472079.rc2638785264@nixpkgs.nixlore.dev>
In-Reply-To: <472079.patch.e83c053e58f4@nixpkgs.nixlore.dev>
References: <472079@nixpkgs.nixlore.dev> <472079.patch.e83c053e58f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472079#discussion_r2638785264
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -67,6 +67,7 @@ buildNpmPackage (finalAttrs: {
>      mkdir -p $out/{bin,share/gemini-cli}
>  
>      npm prune --omit=dev
> +    rm node_modules/shell-quote/print.py

it would be good to add comment, also add 

https://nix.dev/manual/nix/2.26/language/advanced-attributes#adv-attr-disallowedReferences
