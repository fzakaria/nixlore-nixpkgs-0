From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cynthion: build gateware bitstreams and moondancer firmware
Date: Fri, 17 Jul 2026 20:58:16 +0000
Message-ID: <430610.rc3606117343@nixpkgs.nixlore.dev>
In-Reply-To: <430610.rc2249942051@nixpkgs.nixlore.dev>
References: <430610@nixpkgs.nixlore.dev> <430610.rc2249942051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430610#discussion_r3606117343
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -118,6 +118,7 @@ rec {
>          "armv6l-netbsd"
>          "mipsel-netbsd"
>          "riscv64-netbsd"
> +        "riscv32-none"

I think this is the right solution, there are already some `*-none` targets for other platforms used with C. It might make sense to add more platforms in the future, but that's not relevant to this PR.
