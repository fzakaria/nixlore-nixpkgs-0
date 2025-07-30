From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dts-lsp: init at 0.1.5
Date: Wed, 30 Jul 2025 23:54:05 +0000
Message-ID: <429282.rc2244073545@nixpkgs.nixlore.dev>
In-Reply-To: <429282.rc2241745218@nixpkgs.nixlore.dev>
References: <429282@nixpkgs.nixlore.dev> <429282.rc2241745218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429282#discussion_r2244073545
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dts-lsp/package.nix b/pkgs/by-name/dt/dts-lsp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoHash = "sha256-hZZcu3LaG4kkXJSF0uxHrdPB3YWB3hMv+jrMLMDp2aI=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Language Server for Device Tree Source files";
> +    homepage = "https://github.com/igor-prusov/dts-lsp";
> +    changelog = "https://github.com/igor-prusov/dts-lsp/blob/${finalAttrs.src.rev}/CHANGELOG.md";

Makes sense to me. Changed to your recommendation
