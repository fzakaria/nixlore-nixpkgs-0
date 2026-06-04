From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffyml: init at 1.6.1
Date: Thu, 04 Jun 2026 21:40:38 +0000
Message-ID: <527113.rc3359055206@nixpkgs.nixlore.dev>
In-Reply-To: <527113.patch.5e3e20cf909c@nixpkgs.nixlore.dev>
References: <527113@nixpkgs.nixlore.dev> <527113.patch.5e3e20cf909c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527113#discussion_r3359055206
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffyml/package.nix b/pkgs/by-name/di/diffyml/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Structural YAML diff tool with Kubernetes support";
> +    homepage = "https://github.com/szhekpisov/diffyml";
> +    changelog = "https://github.com/szhekpisov/diffyml/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/szhekpisov/diffyml/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
