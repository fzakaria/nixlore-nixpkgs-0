From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scx.full: 1.0.14 -> 1.0.15
Date: Tue, 26 Aug 2025 20:29:08 +0000
Message-ID: <437169.rc2302070202@nixpkgs.nixlore.dev>
In-Reply-To: <437169.rc2301489110@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev> <437169.rc2301489110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169#discussion_r2302070202
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
> @@ -47,7 +47,6 @@ rustPlatform.buildRustPackage {
>        "-C link-args=-lelf"
>        "-C link-args=-lz"
>        "-C link-args=-lzstd"
> -      "-L ${scx.cscheds.dev}/libbpf/src"

I guess we don't need it after all. 

https://github.com/sched-ext/scx/commit/0c1e60d62fb383b116faa45668b687a3ccad63fe
