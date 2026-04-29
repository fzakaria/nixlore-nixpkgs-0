From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoc: init at 0.1.5
Date: Wed, 29 Apr 2026 21:37:47 +0000
Message-ID: <513969.rc3164328275@nixpkgs.nixlore.dev>
In-Reply-To: <513969.rc3157893658@nixpkgs.nixlore.dev>
References: <513969@nixpkgs.nixlore.dev> <513969.rc3157893658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513969#discussion_r3164328275
X-GitHub-Login: caniko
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

Yes, with the bundled `liboo2corelinux64.so.9` this is effectively `x86_64-linux` only. I made that explicit in `meta.platforms` in 6e014416b461.
