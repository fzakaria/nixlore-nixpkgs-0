From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apify-cli: init at 1.12.0; mcpc: init at 0.8.0
Date: Mon, 09 Nov 2026 20:21:19 +0000
Message-ID: <581763.rc4517539723@nixpkgs.nixlore.dev>
In-Reply-To: <581763.patch.4f7c8be107ec@nixpkgs.nixlore.dev>
References: <581763@nixpkgs.nixlore.dev> <581763.patch.4f7c8be107ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581763#discussion_r4517539723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpc/package.nix b/pkgs/by-name/mc/mcpc/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Command-line client for the Model Context Protocol (MCP)";
> +    homepage = "https://github.com/apify/mcpc";
> +    changelog = "https://github.com/apify/mcpc/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/apify/mcpc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
