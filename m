From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Tue, 30 Jun 2026 20:09:36 +0000
Message-ID: <520557.rc3501547791@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3488168886@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3488168886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3501547791
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    clang
> +    pkg-config
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    libbpf
> +    udev

It does link against it, Cardwire depends on the udev crate, which requires libudev via pkg-config to build
