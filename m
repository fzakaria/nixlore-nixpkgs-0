From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sftool: init at 0.1.13; sftool-gui: init at 1.0.2
Date: Thu, 04 Sep 2025 02:18:43 +0000
Message-ID: <440026.rc2320643766@nixpkgs.nixlore.dev>
In-Reply-To: <440026.patch.19393acb7c4e@nixpkgs.nixlore.dev>
References: <440026@nixpkgs.nixlore.dev> <440026.patch.19393acb7c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440026#discussion_r2320643766
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sftool-gui/package.nix b/pkgs/by-name/sf/sftool-gui/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  };
> +  cargoLock = {
> +
> +    outputHashes = {
> +      "sftool-lib-0.1.12" = "sha256-ke+zeLGqBaOsKX6JGgnCBUnb9Zr3++kio6TOm3MGsA8=";
> +    };
> +    lockFile = "${src}/src-tauri/Cargo.lock";
> +  };

```suggestion
   cargoHash = "";
```
