From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Wed, 13 May 2026 20:52:57 +0000
Message-ID: <453892.rc3237382939@nixpkgs.nixlore.dev>
In-Reply-To: <453892.patch.8ea8d55e476e@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev> <453892.patch.8ea8d55e476e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#discussion_r3237382939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "CLI tool for analyzing Claude Code usage from local JSONL files";
> +    homepage = "https://ccusage.com";
> +    changelog = "https://github.com/ryoppippi/ccusage/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/ryoppippi/ccusage/releases/tag/${finalAttrs.src.tag}";
```
