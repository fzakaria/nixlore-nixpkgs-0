From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apify-cli: init at 1.12.0; mcpc: init at 0.8.0
Date: Mon, 09 Nov 2026 20:20:24 +0000
Message-ID: <581763.rc4517530404@nixpkgs.nixlore.dev>
In-Reply-To: <581763.patch.3c6349e6d79c@nixpkgs.nixlore.dev>
References: <581763@nixpkgs.nixlore.dev> <581763.patch.3c6349e6d79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581763#discussion_r4517530404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apify-cli/package.nix b/pkgs/by-name/ap/apify-cli/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Command-line interface for the Apify platform";
> +    homepage = "https://docs.apify.com/cli";
> +    changelog = "https://github.com/apify/apify-cli/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/apify/apify-cli/releases/tag/${finalAttrs.src.tag}";
```
