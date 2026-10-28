From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portprotonqt: init at 1.5.0
Date: Wed, 28 Oct 2026 17:15:27 +0000
Message-ID: <575244.rc4403761522@nixpkgs.nixlore.dev>
In-Reply-To: <575244.patch.308751c391ac@nixpkgs.nixlore.dev>
References: <575244@nixpkgs.nixlore.dev> <575244.patch.308751c391ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575244#discussion_r4403761522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portprotonqt/package.nix b/pkgs/by-name/po/portprotonqt/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +          touch $out
> +        '';
> +  };
> +
> +  meta = {
> +    description = "Graphical frontend for the PortProton compatibility layer";
> +    homepage = "https://git.linux-gaming.ru/Linux-Gaming/PortProtonQt";
> +    changelog = "https://git.linux-gaming.ru/Linux-Gaming/PortProtonQt/src/tag/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://git.linux-gaming.ru/Linux-Gaming/PortProtonQt/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
```
