From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-patina: init at 1.7.0
Date: Sat, 13 Jun 2026 13:00:42 +0000
Message-ID: <530825.rc3407986841@nixpkgs.nixlore.dev>
In-Reply-To: <530825.patch.df57414e817c@nixpkgs.nixlore.dev>
References: <530825@nixpkgs.nixlore.dev> <530825.patch.df57414e817c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530825#discussion_r3407986841
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-patina/package.nix b/pkgs/by-name/zs/zsh-patina/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoHash = "sha256-j2MwEwQhSCUCwANAxr0aZjJ9iS0cGzRRttfK8LONEpg=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A blazingly fast Zsh syntax highlighter";
> +    homepage = "https://github.com/michel-kraemer/zsh-patina";
> +    changelog = "https://github.com/michel-kraemer/zsh-patina/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/michel-kraemer/zsh-patina/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
