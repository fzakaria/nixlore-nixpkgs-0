From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: init at 1.21.0+118
Date: Fri, 29 Aug 2025 22:36:22 +0000
Message-ID: <426803.rc2311495947@nixpkgs.nixlore.dev>
In-Reply-To: <426803.patch.1fa644d711e1@nixpkgs.nixlore.dev>
References: <426803@nixpkgs.nixlore.dev> <426803.patch.1fa644d711e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426803#discussion_r2311495947
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mh/mhabit/package.nix b/pkgs/by-name/mh/mhabit/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    '';
> +    homepage = "https://github.com/FriesI23/mhabit";
> +    changelog = "https://github.com/FriesI23/mhabit/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    mainProgram = "mhabit";
> +    platforms = lib.platforms.all;
> +    badPlatforms = lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.linux;
```
only support linux
