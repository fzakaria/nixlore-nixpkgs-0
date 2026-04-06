From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimdoc-language-server: init at 0.1.2
Date: Mon, 06 Apr 2026 15:44:42 +0000
Message-ID: <502264.rc3040283595@nixpkgs.nixlore.dev>
In-Reply-To: <502264.patch.ef68c92298e7@nixpkgs.nixlore.dev>
References: <502264@nixpkgs.nixlore.dev> <502264.patch.ef68c92298e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502264#discussion_r3040283595
X-GitHub-Login: SuperSandro2000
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

```suggestion
    changelog = "https://github.com/barrettruth/vimdoc-language-server/releases/tag/${finalAttrs.src.tag}";
```
