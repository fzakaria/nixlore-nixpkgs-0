From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unused let bindings and @args
Date: Wed, 29 Apr 2026 21:42:59 +0000
Message-ID: <514611.rc3164349663@nixpkgs.nixlore.dev>
In-Reply-To: <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
References: <514611@nixpkgs.nixlore.dev> <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514611#discussion_r3164349663
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -22,8 +22,7 @@ let
>      the address. See RFC 4291.
>    */
>    ipv6Bits = 128;
> -  ipv6Pieces = 8; # 'x:x:x:x:x:x:x:x'
> -  ipv6PieceBits = 16; # One piece in range from 0 to 0xffff.
> +  ipv6Pieces = 8; # 'x:x:x:x:x:x:x:x' # One piece in range from 0 to 0xffff.

lolwut

```suggestion
  ipv6Pieces = 8; # 'x:x:x:x:x:x:x:x'
```
