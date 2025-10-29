From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.libxcb
Date: Wed, 29 Oct 2025 02:08:30 +0000
Message-ID: <456644.c3459332746@nixpkgs.nixlore.dev>
In-Reply-To: <456644@nixpkgs.nixlore.dev>
References: <456644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456644#issuecomment-3459332746
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this skips over the warning:

```nix
  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-incompatible-pointer-types" ];
```
