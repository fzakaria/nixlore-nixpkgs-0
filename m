From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chiri: init at 0.8.0
Date: Sat, 04 Apr 2026 17:39:49 +0000
Message-ID: <506574.rc3035844485@nixpkgs.nixlore.dev>
In-Reply-To: <506574.patch.ba51b9e73a3b@nixpkgs.nixlore.dev>
References: <506574@nixpkgs.nixlore.dev> <506574.patch.ba51b9e73a3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506574#discussion_r3035844485
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chiri/package.nix b/pkgs/by-name/ch/chiri/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cargo-tauri.hook
> +    nodejs_22
> +    pnpmConfigHook
> +    pnpm_10
> +    rustPlatform.cargoSetupHook

This shouldn't be needed.
```suggestion
```
