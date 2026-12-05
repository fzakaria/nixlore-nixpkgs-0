From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vkd3d-proton: 3.0.1 -> 3.2, add derivation with DLLs
Date: Sat, 05 Dec 2026 16:22:14 +0000
Message-ID: <541792.rc4811982954@nixpkgs.nixlore.dev>
In-Reply-To: <541792.rc4792689134@nixpkgs.nixlore.dev>
References: <541792@nixpkgs.nixlore.dev> <541792.rc4792689134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541792#discussion_r4811982954
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -4,47 +4,72 @@
> [...]
> +        nativeBuildInputs = [
> +          glslang
> +          meson
> +          ninja
> +          wine
> +        ];
> +
> +        buildInputs = lib.optionals isWindows [ pkgsCross.mingwW64.windows.pthreads ];

Done
