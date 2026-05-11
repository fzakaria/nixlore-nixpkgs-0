From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depthcharge-tools: init at 0.6.4
Date: Mon, 11 May 2026 06:24:47 +0000
Message-ID: <518867.rc3216721430@nixpkgs.nixlore.dev>
In-Reply-To: <518867.patch.273396819536@nixpkgs.nixlore.dev>
References: <518867@nixpkgs.nixlore.dev> <518867.patch.273396819536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518867#discussion_r3216721430
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthcharge-tools/package.nix b/pkgs/by-name/de/depthcharge-tools/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    vboot-utils
> +    xz
> +    zstd
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {

consider adding `meta.mainProgram` - this will allow getting the binary with `lib.getExe` and running it via `nix run`
