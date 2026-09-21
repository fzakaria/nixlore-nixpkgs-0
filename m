From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib45d: fix gcc153+ compilation
Date: Mon, 21 Sep 2026 14:04:15 +0000
Message-ID: <565379.rc4062872796@nixpkgs.nixlore.dev>
In-Reply-To: <565379.patch.3d319bcad95d@nixpkgs.nixlore.dev>
References: <565379@nixpkgs.nixlore.dev> <565379.patch.3d319bcad95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565379#discussion_r4062872796
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib45d/package.nix b/pkgs/by-name/li/lib45d/package.nix
> @@ -6,21 +6,16 @@
> [...]
>    patches = [
> -    # https://github.com/45Drives/lib45d/issues/3
> -    # fix "error: 'uintmax_t' has not been declared" build failure until next release
> -    (fetchpatch {
> -      url = "https://github.com/45Drives/lib45d/commit/a607e278182a3184c004c45c215aa22c15d6941d.patch";
> -      hash = "sha256-sMAvOp4EjBXGHa9PGuuEqJvpEvUlMuzRKCfq9oqQLgY=";
> -    })
> +    ./stringstream.patch

```suggestion
    # https://github.com/45Drives/lib45d/pull/5
    ./stringstream.patch
```
