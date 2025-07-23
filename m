From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torch: init at 1.0.0-unstable-2026-10-27
Date: Wed, 23 Jul 2025 05:52:04 +0000
Message-ID: <427598.rc2224444939@nixpkgs.nixlore.dev>
In-Reply-To: <427598.patch.6e8c1ea369c0@nixpkgs.nixlore.dev>
References: <427598@nixpkgs.nixlore.dev> <427598.patch.6e8c1ea369c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427598#discussion_r2224444939
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torch/package.nix b/pkgs/by-name/to/torch/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    mainProgram = "torch";
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ qubitnano ];
> +    license = with lib.licenses; [
> +      mit
> +      unfree # Reverse engineering
> +    ];
> +    hydraPlatforms = [ ];

```suggestion

```
Hydra doesn't build unfree anyway
