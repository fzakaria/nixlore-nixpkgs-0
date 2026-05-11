From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luau-lsp-proxy: init at 0.1.0
Date: Mon, 11 May 2026 05:05:28 +0000
Message-ID: <480747.rc3216458466@nixpkgs.nixlore.dev>
In-Reply-To: <480747.patch.9681276dffdc@nixpkgs.nixlore.dev>
References: <480747@nixpkgs.nixlore.dev> <480747.patch.9681276dffdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480747#discussion_r3216458466
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp-proxy/package.nix b/pkgs/by-name/lu/luau-lsp-proxy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Luau-lsp proxy that communicates with the companion plugin";
> +    homepage = "https://github.com/4teapo/luau-lsp-proxy";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = [ ];

New packages without maintainers are not accepted; please add yourself in a separate commit by following the instructions in [maintainers/README.md](https://github.com/NixOS/nixpkgs/tree/master/maintainers/README.md).
