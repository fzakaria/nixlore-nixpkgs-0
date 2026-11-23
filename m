From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undock: 0.14.1 -> 0.15.0
Date: Mon, 23 Nov 2026 08:30:48 +0000
Message-ID: <591859.rc4663394214@nixpkgs.nixlore.dev>
In-Reply-To: <591859.patch.e901e6aea527@nixpkgs.nixlore.dev>
References: <591859@nixpkgs.nixlore.dev> <591859.patch.e901e6aea527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591859#discussion_r4663394214
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undock/package.nix b/pkgs/by-name/un/undock/package.nix
> @@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
>      # On Go 1.27 the vendored x/net v0.54.0 wraps the standard library's
>      # HTTP/2, which lacks http2.TrailerPrefix, so the vendored grpc v1.80.0
>      # fails to compile. http2legacy keeps x/net's own implementation.
> -    "http2legacy" # fix for v0.14.1 - upstream main branch already has the fix

This can be removed now, I'll do a follow-up PR for that
