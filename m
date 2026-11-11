From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Wed, 11 Nov 2026 20:00:26 +0000
Message-ID: <519608.rc4542668969@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4542668969
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Mod manager and companion tool for Deadlock";
> +    homepage = "https://github.com/Slush97/grimoire";
> +    changelog = "https://github.com/Slush97/grimoire/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    mainProgram = "grimoire";

```suggestion
    mainProgram = "grimoire";
    maintainers = with lib.maintainers; [
      justdeeevin
      gegnep
    ];
```
