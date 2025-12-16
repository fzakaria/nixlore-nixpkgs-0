From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgl: init at 0.17.0
Date: Tue, 16 Dec 2025 02:59:09 +0000
Message-ID: <469914.rc2621575755@nixpkgs.nixlore.dev>
In-Reply-To: <469914.rc2621477423@nixpkgs.nixlore.dev>
References: <469914@nixpkgs.nixlore.dev> <469914.rc2621477423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469914#discussion_r2621575755
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = {
> +    description = "Add-on Compiler for the Bedrock Edition of Minecraft";
> +    homepage = "https://github.com/ink0rr/rgl";
> +    changelog = "https://github.com/ink0rr/rgl/releases/tag/v${version}";
> +    license = with lib.licenses; [
> +      unfree
> +      mit
> +    ];

The mit parts are in the install scripts & upgrade code and the actual project it self is unfree.

https://github.com/ink0rr/rgl/blob/4afb09f0f67443587b6d9259d9e047b7ec30c968/src/commands/upgrade.rs#L85
and many more places.
