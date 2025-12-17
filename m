From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwq: init at 0.1.1
Date: Wed, 17 Dec 2025 15:04:49 +0000
Message-ID: <465521.rc2627429112@nixpkgs.nixlore.dev>
In-Reply-To: <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
References: <465521@nixpkgs.nixlore.dev> <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465521#discussion_r2627429112
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      --fish <($out/bin/gwq completion fish) \
> +      --zsh <($out/bin/gwq completion zsh)
> +  '';
> +
> +  meta = {
> +    description = "Git worktree manager with fuzzy finder interface";
> +    homepage = "https://github.com/d-kuro/gwq";
> +    changelog = "https://github.com/d-kuro/gwq/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/d-kuro/gwq/releases/tag/v${finalAttrs.version}";
```
