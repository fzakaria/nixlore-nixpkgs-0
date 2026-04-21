From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icey: init at 2.5.1
Date: Tue, 21 Apr 2026 10:36:21 +0000
Message-ID: <504863.rc3116805326@nixpkgs.nixlore.dev>
In-Reply-To: <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
References: <504863@nixpkgs.nixlore.dev> <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504863#discussion_r3116805326
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icey/package.nix b/pkgs/by-name/ic/icey/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +      "-DWITH_OPENCV=OFF"
> +    ];
> +
> +    preConfigure = ''
> +      mkdir -p .nix-vendored
> +      cp -R ${vendoredLibuv} .nix-vendored/libuv
> +      cp -R ${vendoredLlhttp} .nix-vendored/llhttp
> +      cp -R ${vendoredZlib} .nix-vendored/zlib

it might be better to package these separately, what's the motivation behind doing it like this?
