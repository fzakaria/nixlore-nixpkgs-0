From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 19 Jan 2026 14:58:56 +0000
Message-ID: <479322.rc2705112428@nixpkgs.nixlore.dev>
In-Reply-To: <479322.rc2695189370@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.rc2695189370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2705112428
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -88,7 +88,7 @@ self: super: {
>          };
>        }
>      else
> -      throw "Musl libc only supports 64-bit Linux systems.";
> +      throw "Musl libc only supports 64-bit Linux systems, and i686-linux.";

I was able to build `pkgsCross.musl32.perl` , is it broken?
