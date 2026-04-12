From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdformat: init at 0.2.0
Date: Sun, 12 Apr 2026 19:35:21 +0000
Message-ID: <509234.rc3070065464@nixpkgs.nixlore.dev>
In-Reply-To: <509234.rc3070062970@nixpkgs.nixlore.dev>
References: <509234@nixpkgs.nixlore.dev> <509234.rc3070062970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509234#discussion_r3070065464
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "TARGET=${finalAttrs.pname}"
> +    "LSBLK_PATH=${lib.getExe' util-linuxMinimal "lsblk"}"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 ${finalAttrs.pname} $out/bin/${finalAttrs.pname}

Done.
