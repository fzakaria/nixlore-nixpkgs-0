From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Sun, 22 Mar 2026 17:58:29 +0000
Message-ID: <496916.rc2971845580@nixpkgs.nixlore.dev>
In-Reply-To: <496916.patch.20a971a14bfe@nixpkgs.nixlore.dev>
References: <496916@nixpkgs.nixlore.dev> <496916.patch.20a971a14bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916#discussion_r2971845580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -5,44 +5,45 @@
> [...]
>    nativeBuildInputs = [
>      nodejs
>      nodejs.python
>      buildPackages.npmHooks.npmConfigHook
> -    php84.packages.composer
> -    php84.composerHooks2.composerInstallHook
> +    php'.packages.composer
> +    php'.composerHooks2.composerInstallHook

```suggestion
    php.packages.composer
    php.composerHooks2.composerInstallHook
```
