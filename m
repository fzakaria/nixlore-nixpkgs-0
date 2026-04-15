From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igf: init at 1.1.2
Date: Wed, 15 Apr 2026 23:46:02 +0000
Message-ID: <504271.rc3090024798@nixpkgs.nixlore.dev>
In-Reply-To: <504271.rc3086410356@nixpkgs.nixlore.dev>
References: <504271@nixpkgs.nixlore.dev> <504271.rc3086410356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271#discussion_r3090024798
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igf/package.nix b/pkgs/by-name/ig/igf/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +    mkdir -p externals/radare/r2hermes.wasm/dist
> +    cp -r ${grapefruitSrc}/externals/radare/r2hermes.wasm/. externals/radare/r2hermes.wasm/
> +    install -Dm644 gui/dist/hbc.wasm externals/radare/r2hermes.wasm/dist/hbc.wasm
> +  '';
> +
> +  preBuild = ''
> +    mkdir -p node_modules/frida/build node_modules/frida16/build

Wdym? the frida and frida16 folder names?
