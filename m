From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.monai: 1.5.0 -> 1.5.1
Date: Mon, 22 Sep 2025 23:26:13 +0000
Message-ID: <445297.c3321869038@nixpkgs.nixlore.dev>
In-Reply-To: <445297@nixpkgs.nixlore.dev>
References: <445297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445297#issuecomment-3321869038
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> unpacking source archive /build/download.tar.gz
> error: hash mismatch in fixed-output derivation '/nix/store/cq5h5b2g9z12b6h9gbfgj8v53fwyr4gl-source.drv':
>          specified: sha256-I0cZOHrTYGm07LCdVaXxBgEzPT4jHHbWskgACRqnXBQ=
>             got:    sha256-GhyUOp/iLpuKKQAwQsA6D7IiW8ym8QTC4OmRxEKydVA=
> ```

Unfortunately I didn't take my own advice:

```
    # note: upstream consistently seems to modify the tag shortly after release,
    # so best to wait a few days before updating
```

Fixed now.
