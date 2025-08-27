From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bower: Migrate to fetchYarnDeps
Date: Wed, 27 Aug 2025 12:50:36 +0000
Message-ID: <437344.rc2303838311@nixpkgs.nixlore.dev>
In-Reply-To: <437344.patch.ea2bae55c6c9@nixpkgs.nixlore.dev>
References: <437344@nixpkgs.nixlore.dev> <437344.patch.ea2bae55c6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437344#discussion_r2303838311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bower/package.nix b/pkgs/by-name/bo/bower/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    yarnConfigHook
> +    yarnInstallHook
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/bower/bower/releases/tag/v${finalAttrs.version}";
> +    description = "The browser package manager";

```suggestion
    description = "Package manager for the web";
```
