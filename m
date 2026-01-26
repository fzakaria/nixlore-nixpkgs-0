From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 26 Jan 2026 12:03:27 +0000
Message-ID: <479132.rc2727347529@nixpkgs.nixlore.dev>
In-Reply-To: <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2727347529
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    version
> +    src
> +    node_modules
> +    patches
> +    ;
> +
> +  cargoRoot = "packages/desktop/src-tauri";
> +  cargoHash = "sha256-bDerZNh8zzd7JgvPI5PSjCVnFwOEV4eyy21mkK3cTms=";

```suggestion
  cargoHash = "sha256-bLM/ZcUaaswFrg+WogY81HnTn5do/7tu+JA/+tJNmMw=";
```
