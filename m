From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_ng: support building python bindings
Date: Fri, 31 Jul 2026 06:07:47 +0000
Message-ID: <546283.c5139873515@nixpkgs.nixlore.dev>
In-Reply-To: <546283@nixpkgs.nixlore.dev>
References: <546283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546283#issuecomment-5139873515
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why my environment is different.  Mine is `x86_64-linux`, nix `2.34.8` (and `2.35.1`). Slightly more hermetic flake reference also fails the same:

```
$ nix build github:NixOS/nixpkgs/staging#pypy3Packages.libcap_ng.tests.python
error: attribute 'libcap_ng' missing
       at «github:NixOS/nixpkgs/b24cff5be70e80e212ee1c33758c0a57f2f9f5ec»/pkgs/by-name/li/libcap_ng/package.nix:69:16:
           68|       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
           69|       python = python3Packages.libcap_ng;
             |                ^
           70|     };
```
