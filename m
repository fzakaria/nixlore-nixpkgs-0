From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openboardview: 9.95.2 -> 10.0.0
Date: Sat, 18 Jul 2026 15:31:52 +0000
Message-ID: <539727.rc3608644777@nixpkgs.nixlore.dev>
In-Reply-To: <539727.patch.01397f0372c6@nixpkgs.nixlore.dev>
References: <539727@nixpkgs.nixlore.dev> <539727.patch.01397f0372c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539727#discussion_r3608644777
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openboardview/package.nix b/pkgs/by-name/op/openboardview/package.nix
> @@ -11,32 +11,26 @@
> [...]
> -    })
> -  ];
> -
>    nativeBuildInputs = [
>      cmake
>      pkg-config
>      python3
> +    python3Packages.jinja2

is this really needed at build time?
