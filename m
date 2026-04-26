From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Sun, 26 Apr 2026 10:32:07 +0000
Message-ID: <508733.rc3143344078@nixpkgs.nixlore.dev>
In-Reply-To: <508733.patch.7affadfc36ff@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev> <508733.patch.7affadfc36ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#discussion_r3143344078
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcap/package.nix b/pkgs/by-name/hy/hyprcap/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "HyprCap is a utility to easily capture screenshots and screen recordings on Hyprland";
> +    homepage = "https://github.com/alonso-herreros/Hyprcap";
> +    license = lib.licenses.gpl3;
> +    mainProgram = "hyprcap";

```suggestion
    mainProgram = "hyprcap";
    maintainers = [ ... ];
```
