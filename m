From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lander: init at 0-unstable-2022-08-20
Date: Tue, 30 Dec 2025 00:35:08 +0000
Message-ID: <446676.rc2651994269@nixpkgs.nixlore.dev>
In-Reply-To: <446676.patch.ad6ed76fe042@nixpkgs.nixlore.dev>
References: <446676@nixpkgs.nixlore.dev> <446676.patch.ad6ed76fe042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446676#discussion_r2651994269
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lander/package.nix b/pkgs/by-name/la/lander/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = {
> +    description = "Classic curses-based lunar lander arcade game";
> +    homepage = "https://github.com/staceycampbell/lander";
> +    license = lib.licenses.gpl2Only;
> +    mainProgram = "lander";
> +    platforms = lib.platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Classic curses-based lunar lander arcade game";
    homepage = "https://github.com/staceycampbell/lander";
    license = lib.licenses.gpl2Only;
    mainProgram = "lander";
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ Zaczero ];
  };
```
