From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb-launcher: init at 16.12
Date: Mon, 31 Aug 2026 19:09:44 +0000
Message-ID: <553579.rc3897537107@nixpkgs.nixlore.dev>
In-Reply-To: <553579.patch.b22737e110e8@nixpkgs.nixlore.dev>
References: <553579@nixpkgs.nixlore.dev> <553579.patch.b22737e110e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553579#discussion_r3897537107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bb-launcher/package.nix b/pkgs/by-name/bb/bb-launcher/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      different build, or set `shadps4 = null` to manage builds entirely from
> +      within the app.
> +    '';
> +    homepage = "https://github.com/rainmakerv3/BB_Launcher";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ kilyanni ];
> +    mainProgram = "BB_Launcher";
> +    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86_64;

```suggestion
    platforms = [ "x86_64-linux" ];
```
