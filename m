From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoc: init at 0.1.5
Date: Tue, 28 Apr 2026 23:56:20 +0000
Message-ID: <513969.rc3157893658@nixpkgs.nixlore.dev>
In-Reply-To: <513969.patch.1bce611e9ab3@nixpkgs.nixlore.dev>
References: <513969@nixpkgs.nixlore.dev> <513969.patch.1bce611e9ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513969#discussion_r3157893658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retoc/package.nix b/pkgs/by-name/re/retoc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "-p"
> +    "retoc_cli"
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    install -Dm444 ${oodleLib} "$out/bin/liboo2corelinux64.so.9"

Does this mean we are x64_86-linux only?
