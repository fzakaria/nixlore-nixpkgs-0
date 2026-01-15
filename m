From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Thu, 15 Jan 2026 16:50:44 +0000
Message-ID: <479322.rc2695189370@nixpkgs.nixlore.dev>
In-Reply-To: <479322.patch.5500570e9fb6@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.patch.5500570e9fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2695189370
X-GitHub-Login: Gskartwii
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

Perl seems to be broken on i686-linux-musl. But maybe it could be worth working towards support for this platform?
