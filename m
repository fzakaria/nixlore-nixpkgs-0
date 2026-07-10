From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legacy-launcher: init at 1.169.1
Date: Fri, 10 Jul 2026 13:39:01 +0000
Message-ID: <488490.rc3559329666@nixpkgs.nixlore.dev>
In-Reply-To: <488490.patch.e4a51220a246@nixpkgs.nixlore.dev>
References: <488490@nixpkgs.nixlore.dev> <488490.patch.e4a51220a246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488490#discussion_r3559329666
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legacy-launcher/package.nix b/pkgs/by-name/le/legacy-launcher/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    '';
> +
> +  meta = {
> +    description = "Stable, fast and simple Minecraft Launcher";
> +    homepage = "https://llaun.ch";
> +    mainProgram = "legacylauncher";
> +    maintainers = with lib.maintainers; [ getpsyched ];
> +  };

Blocking: Please mark this as unfree as it could lead to a legal issue as the [main website was DMCA'ed by mojang](https://llaun.ch/en)


```suggestion
  meta = {
    description = "Stable, fast and simple Minecraft Launcher";
    homepage = "https://llaun.ch";
    mainProgram = "legacylauncher";
    licence = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ getpsyched ];
  };
```
