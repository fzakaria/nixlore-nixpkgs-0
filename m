From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-rime: init at 0-unstable-2026-09-29
Date: Sat, 22 Aug 2026 12:42:14 +0000
Message-ID: <551728.rc3836055365@nixpkgs.nixlore.dev>
In-Reply-To: <551728.patch.75188441643c@nixpkgs.nixlore.dev>
References: <551728@nixpkgs.nixlore.dev> <551728.patch.75188441643c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551728#discussion_r3836055365
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-rime/package.nix b/pkgs/by-name/oh/oh-my-rime/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      patch:
> +        __include: oh_my_rime_suggested_default:/
> +      ```
> +    '';
> +    homepage = "https://github.com/Mintimate/oh-my-rime";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ ulic-youthlic ];
> +    platforms = lib.platforms.all;

```suggestion
```
