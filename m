From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix darwin build
Date: Fri, 30 Jan 2026 01:06:15 +0000
Message-ID: <485174.rc2744186793@nixpkgs.nixlore.dev>
In-Reply-To: <485174.rc2744182104@nixpkgs.nixlore.dev>
References: <485174@nixpkgs.nixlore.dev> <485174.rc2744182104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485174#discussion_r2744186793
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -339,6 +339,7 @@ stdenv.mkDerivation {
>          inherit (builtins) storeDir;
>        }
>      }
> +    patch -p1 -d swift -i ${./patches/swift-Frontend-Fix-a-small-unique_ptr-array-access.patch}

This whole derivation is setup this way
