From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce multiple versions of ZLS
Date: Sat, 06 Sep 2025 23:55:20 +0000
Message-ID: <438854.rc2328409325@nixpkgs.nixlore.dev>
In-Reply-To: <438854.patch.e03b4efc098c@nixpkgs.nixlore.dev>
References: <438854@nixpkgs.nixlore.dev> <438854.patch.e03b4efc098c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438854#discussion_r2328409325
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9262,6 +9262,13 @@ with pkgs;
>  
>    zigStdenv = if stdenv.cc.isZig then stdenv else lowPrio zig.passthru.stdenv;
>  
> +  inherit (callPackages ../development/tools/zls { })
> +    zls_0_14

shouldn't we also expose `zls_0_15` ?
