From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kittysay: 0.8.0 -> 1.1.1
Date: Sun, 22 Mar 2026 15:52:52 +0000
Message-ID: <502232.rc2971692633@nixpkgs.nixlore.dev>
In-Reply-To: <502232.patch.0e8fcb56c74c@nixpkgs.nixlore.dev>
References: <502232@nixpkgs.nixlore.dev> <502232.patch.0e8fcb56c74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502232#discussion_r2971692633
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kittysay/package.nix b/pkgs/by-name/ki/kittysay/package.nix
> @@ -14,10 +14,13 @@ rustPlatform.buildRustPackage {
> [...]
> -    hash = "sha256-ZYHrDBJ8cTqJAh2KUGSCsS1bY/emHRodPxZX2vxAhDs=";
> +    hash = "sha256-+WrIMte1RXi8nZNvrH/e/2JMx39LkKi8pkq/TUfmzFo=";
>    };
>  
> -  cargoHash = "sha256-LIAXlOArm5V7Kbm82GDRs3XvMTgKjuOL2C+fQfEDwb4=";
> +  cargoHash = "sha256-7bAPKZAiX/p5xvIbGBBf8O1rksnizIJfMkUwhkpouAA=";
> +
> +  strictDeps = true;

strictDeps defaults to true for buildRustPackage
```suggestion
```
