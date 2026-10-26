From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gram: use `gitMinimal` in place of `git`, reorganise attributes
Date: Mon, 26 Oct 2026 20:45:12 +0000
Message-ID: <579367.rc4382263234@nixpkgs.nixlore.dev>
In-Reply-To: <579367.rc4382226193@nixpkgs.nixlore.dev>
References: <579367@nixpkgs.nixlore.dev> <579367.rc4382226193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579367#discussion_r4382263234
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
> @@ -128,7 +127,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      mkdir -p $out/Applications $out/bin
>      # Gram expects git next to its own binary
> -    ln -s ${lib.getExe git} $app_path/Contents/MacOS/git
> +    ln -s ${lib.getExe gitMinimal} $app_path/Contents/MacOS/git

https://github.com/NixOS/nixpkgs/blob/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504/pkgs/by-name/gi/gitMinimal/package.nix#L12
