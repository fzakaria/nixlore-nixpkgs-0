From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shdoc: init at 1.4
Date: Thu, 10 Sep 2026 16:32:18 +0000
Message-ID: <542050.rc3981311030@nixpkgs.nixlore.dev>
In-Reply-To: <542050.patch.dc3b0947a213@nixpkgs.nixlore.dev>
References: <542050@nixpkgs.nixlore.dev> <542050.patch.dc3b0947a213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542050#discussion_r3981311030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shdoc/package.nix b/pkgs/by-name/sh/shdoc/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Javadoc documentation generator for shell scripts (bash, sh, zsh)";
> +    homepage = "https://github.com/reconquest/shdoc";
> +    changelog = "https://github.com/reconquest/shdoc/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/reconquest/shdoc/releases/tag/${finalAttrs.src.tag}";
```
