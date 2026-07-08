From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.70.5 -> 2.71.0, adopt package
Date: Wed, 08 Jul 2026 11:58:46 +0000
Message-ID: <539559.rc3543712377@nixpkgs.nixlore.dev>
In-Reply-To: <539559.patch.d50806f07118@nixpkgs.nixlore.dev>
References: <539559@nixpkgs.nixlore.dev> <539559.patch.d50806f07118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539559#discussion_r3543712377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chezmoi/package.nix b/pkgs/by-name/ch/chezmoi/package.nix
> @@ -42,12 +42,12 @@ buildGoModule (finalAttrs: {
> [...]
> +  meta = with lib; {
>      description = "Manage your dotfiles across multiple machines, securely";
>      homepage = "https://www.chezmoi.io/";
>      changelog = "https://github.com/twpayne/chezmoi/releases/tag/v${finalAttrs.version}";
> -    license = lib.licenses.mit;
> -    maintainers = [ ];
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Holiu618 ];

```suggestion
    maintainers = with lib.maintainers; [ Holiu618 ];
```
