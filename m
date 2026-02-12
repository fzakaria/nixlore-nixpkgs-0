From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: re-init at 1.26.2
Date: Thu, 12 Feb 2026 21:27:34 +0000
Message-ID: <485640.rc2801139163@nixpkgs.nixlore.dev>
In-Reply-To: <485640.patch.6df884224bb7@nixpkgs.nixlore.dev>
References: <485640@nixpkgs.nixlore.dev> <485640.patch.6df884224bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485640#discussion_r2801139163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    (lib.getLib stdenv.cc.cc)
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r opt $out/opt

$out/lib/$pname
