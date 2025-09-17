From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vo1ded-panel: init at 1.0.0
Date: Wed, 17 Sep 2025 19:46:35 +0000
Message-ID: <443840.rc2356604041@nixpkgs.nixlore.dev>
In-Reply-To: <443840.patch.dfcffff83333@nixpkgs.nixlore.dev>
References: <443840@nixpkgs.nixlore.dev> <443840.patch.dfcffff83333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443840#discussion_r2356604041
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vo1ded-panel/package.nix b/pkgs/by-name/vo/vo1ded-panel/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/Vo1dSh4d0w/vo1ded-panel";
> +    description = "Simple shell for Hyprland made with ags";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.vo1dsh4d0w ];
> +    mainProgram = "vo1ded-panel";
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/Vo1dSh4d0w/vo1ded-panel";
    description = "Simple shell for Hyprland made with ags";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.vo1dsh4d0w ];
    mainProgram = "vo1ded-panel";
    platforms = lib.platforms.linux;
  };
```
