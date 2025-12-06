From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: 0.25.2 -> 0.25.3
Date: Sat, 06 Dec 2025 12:00:02 +0000
Message-ID: <466674.rc2594780062@nixpkgs.nixlore.dev>
In-Reply-To: <466674.patch.5af53f1b4145@nixpkgs.nixlore.dev>
References: <466674@nixpkgs.nixlore.dev> <466674.patch.5af53f1b4145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466674#discussion_r2594780062
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -52,7 +52,7 @@ let
>  
>      outputHashMode = "recursive";
>      outputHashAlgo = "sha256";
> -    outputHash = "sha256-j9jBxhDi1COowOh5sDjOuVJdHf2/RSwZ0cQUD/j2jt0=";
> +    outputHash = "sha256-im9eVhsJ7sIxdYPugUP5Gi/ugr4I1c8aa3UzuArOxp8=";

Got a hash mismatch when building this:
```
error: hash mismatch in fixed-output derivation '/nix/store/ck587lhv1dvk2j7hi7j3xmhgv0zis26d-memos-protobuf-gen-0.25.3.drv':
         specified: sha256-im9eVhsJ7sIxdYPugUP5Gi/ugr4I1c8aa3UzuArOxp8=
            got:    sha256-MkxZo0tMIQQCni4gW+EDGpzb6C4T/d0A5nDTodhIMPY=
```
