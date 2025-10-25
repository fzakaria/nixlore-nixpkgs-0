From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprfreeze: init at 1.2.0
Date: Sat, 25 Oct 2025 02:16:06 +0000
Message-ID: <454367.rc2462353220@nixpkgs.nixlore.dev>
In-Reply-To: <454367.patch.86a92e49c4aa@nixpkgs.nixlore.dev>
References: <454367@nixpkgs.nixlore.dev> <454367.patch.86a92e49c4aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454367#discussion_r2462353220
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprfreeze/package.nix b/pkgs/by-name/hy/hyprfreeze/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Utility to suspend a game process (and other programs) in Hyprland";
> +    homepage = "https://github.com/Zerodya/hyprfreeze";
> +    license = licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ zerodya ];
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
