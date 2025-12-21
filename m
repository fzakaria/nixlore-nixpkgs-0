From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.x86_64-freebsd.pkgsStatic.ghc: fix build
Date: Sun, 21 Dec 2025 13:01:50 +0000
Message-ID: <472361.c3678776747@nixpkgs.nixlore.dev>
In-Reply-To: <472361@nixpkgs.nixlore.dev>
References: <472361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472361#issuecomment-3678776747
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives me a static hello binary now :tada:

```
% file /nix/store/3h0b3fsdbmkmwbpc88f751wdy5gvprfn-hello-static-x86_64-unknown-freebsd-1.0.0.2/bin/hello
/nix/store/3h0b3fsdbmkmwbpc88f751wdy5gvprfn-hello-static-x86_64-unknown-freebsd-1.0.0.2/bin/hello: ELF 64-bit LSB executable, x86-64, version 1 (FreeBSD), statically linked, for FreeBSD 15.0 (1500068), FreeBSD-style, stripped
```

Edit: unfortunately the regular, non-static build fails :D. Not sure whether that was the case before already or not.
