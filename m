From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependecies, set mainProgram
Date: Mon, 02 Mar 2026 13:01:17 +0000
Message-ID: <462517.rc2872320077@nixpkgs.nixlore.dev>
In-Reply-To: <462517.patch.9464247f1992@nixpkgs.nixlore.dev>
References: <462517@nixpkgs.nixlore.dev> <462517.patch.9464247f1992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462517#discussion_r2872320077
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cmake
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
> +
> +  dependencies = [ pillow ];

```suggestion
  dependencies = [
    packaging
    pillow
  ];
```
