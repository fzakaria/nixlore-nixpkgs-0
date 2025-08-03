From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cynthion: build gateware bitstreams and moondancer firmware
Date: Sun, 03 Aug 2025 11:49:29 +0000
Message-ID: <430610.rc2249942051@nixpkgs.nixlore.dev>
In-Reply-To: <430610.patch.e58e0e8cfb1a@nixpkgs.nixlore.dev>
References: <430610@nixpkgs.nixlore.dev> <430610.patch.e58e0e8cfb1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430610#discussion_r2249942051
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -118,6 +118,7 @@ rec {
>          "armv6l-netbsd"
>          "mipsel-netbsd"
>          "riscv64-netbsd"
> +        "riscv32-none"

Is not recognized as a valid platform unless present here.
