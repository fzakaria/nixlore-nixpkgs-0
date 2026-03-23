From: "barrettruth" <barrettruth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimdoc-language-server: init at 0.1.2
Date: Mon, 23 Mar 2026 15:55:21 +0000
Message-ID: <502264.rc2975957605@nixpkgs.nixlore.dev>
In-Reply-To: <502264.rc2973150780@nixpkgs.nixlore.dev>
References: <502264@nixpkgs.nixlore.dev> <502264.rc2973150780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502264#discussion_r2975957605
X-GitHub-Login: barrettruth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimdoc-language-server/package.nix b/pkgs/by-name/vi/vimdoc-language-server/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Language server for vim help files";
> +    homepage = "https://github.com/barrettruth/vimdoc-language-server";
> +    changelog = "https://github.com/barrettruth/vimdoc-language-server/releases/tag/v${finalAttrs.version}";

How shall compromise here? Are more changes needed (doesn't seem like it)?

Thanks for your review.
