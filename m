From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen-studio: init at 0.3.0
Date: Wed, 16 Jul 2025 05:58:35 +0000
Message-ID: <425609.rc2209318843@nixpkgs.nixlore.dev>
In-Reply-To: <425609.patch.759eb5d4a946@nixpkgs.nixlore.dev>
References: <425609@nixpkgs.nixlore.dev> <425609.patch.759eb5d4a946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425609#discussion_r2209318843
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutgen-studio/package.nix b/pkgs/by-name/lu/lutgen-studio/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=^lutgen-studio-v([0-9.]+)$" ];
> +  };
> +
> +  meta = {
> +    description = "Offical GUI for Lutgen, the best way to apply popular colorschemes to any image or wallpaper";

```suggestion
    description = "Official GUI for Lutgen, the best way to apply popular colorschemes to any image or wallpaper";
```
Missed a typo
