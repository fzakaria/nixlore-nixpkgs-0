From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: 0.0.34 -> 0.0.36
Date: Sat, 21 Mar 2026 13:14:15 +0000
Message-ID: <501828.rc2969575237@nixpkgs.nixlore.dev>
In-Reply-To: <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
References: <501828@nixpkgs.nixlore.dev> <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501828#discussion_r2969575237
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
> @@ -1,83 +1,140 @@
> [...]
>    meta = {
>      description = "CLI tool for interacting with the Filen cloud";
>      homepage = "https://github.com/FilenCloudDienste/filen-cli";
> -    changelog = "https://github.com/FilenCloudDienste/filen-cli/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/FilenCloudDienste/filen-cli/releases/tag/v${version}";
>      license = lib.licenses.agpl3Only;
>      maintainers = with lib.maintainers; [ eilvelia ];
>      mainProgram = "filen";

```suggestion
    mainProgram = "filen";
    platforms = [
      "aarch64-darwin"
      "aarch64-linux"
      "x86_64-darwin"
      "x86_64-linux"
    ];
```
