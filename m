From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {zig, zls}: add 0.16.0 versions; default to v0.16.0
Date: Mon, 13 Apr 2026 22:20:40 +0000
Message-ID: <509719.c4239993773@nixpkgs.nixlore.dev>
In-Reply-To: <509719@nixpkgs.nixlore.dev>
References: <509719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509719#issuecomment-4239993773
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-vet nixpkgs-vet reports:
```
> - Attribute `pkgs.zig_0_16` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
>  (NPV-166)
```

I am not sure if that's really something I should do as I couldn't find an example in `pkgs/top-level/all-packages.nix` where that was done before.

Could you please take a look?
