From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshstack-cli: init at 0.10.0
Date: Mon, 09 Nov 2026 20:46:23 +0000
Message-ID: <571333.rc4517781037@nixpkgs.nixlore.dev>
In-Reply-To: <571333.patch.54dad6a4a789@nixpkgs.nixlore.dev>
References: <571333@nixpkgs.nixlore.dev> <571333.patch.54dad6a4a789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571333#discussion_r4517781037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshstack-cli/package.nix b/pkgs/by-name/me/meshstack-cli/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Command line interface for meshStack";
> +    homepage = "https://github.com/meshcloud/meshstack-cli";
> +    changelog = "https://github.com/meshcloud/meshstack-cli/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/meshcloud/meshstack-cli/releases/tag/${finalAttrs.src.tag}";
```
