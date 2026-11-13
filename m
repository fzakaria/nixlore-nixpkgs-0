From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlcxx: fix build
Date: Fri, 13 Nov 2026 10:52:34 +0000
Message-ID: <587152.r5889712240@nixpkgs.nixlore.dev>
In-Reply-To: <587152@nixpkgs.nixlore.dev>
References: <587152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587152#pullrequestreview-5889712240
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also, still fails to build for me with

```
copying path '/nix/store/5iqngkps62crnmxq34vdc3rb1wg2qc5z-ptrdiff.patch' from 'https://cache.nixos.org'...
copying path '/nix/store/f8jvp0kkpkihjfpgipb6nn64a8crjf26-c++17.patch' from 'https://cache.nixos.org'...
copying path '/nix/store/mc5ffxyqngjsp33wa2lvwqm59fy2k8xj-htmlcxx-0.87.tar.gz' from 'https://cache.nixos.org'...
Running phase: unpackPhase
unpacking source archive /nix/store/mc5ffxyqngjsp33wa2lvwqm59fy2k8xj-htmlcxx-0.87.tar.gz
source root is htmlcxx-0.87
setting SOURCE_DATE_EPOCH to timestamp 1546093567 of file "htmlcxx-0.87/ylwrap"
Running phase: patchPhase
applying patch /nix/store/5iqngkps62crnmxq34vdc3rb1wg2qc5z-ptrdiff.patch
patching file html/tree.h
Hunk #1 succeeded at 45 with fuzz 2.
applying patch /nix/store/f8jvp0kkpkihjfpgipb6nn64a8crjf26-c++17.patch
patching file html/CharsetConverter.cc
patching file html/CharsetConverter.h
applying patch /nix/store/bk2lnif2zbdsp0wbrvr0jh8c0r916sn8-c++20.patch
patching file html/tree.h
Hunk #1 succeeded at 417 (offset 1 line).
Hunk #2 succeeded at 673 (offset 1 line).
Hunk #3 succeeded at 701 (offset 1 line).
Hunk #4 succeeded at 757 (offset 1 line).
Hunk #5 succeeded at 777 (offset 1 line).
Hunk #6 succeeded at 805 (offset 1 line).
Hunk #7 succeeded at 865 (offset 1 line).
substituteStream() in derivation htmlcxx-0.87: ERROR: pattern allocate\(1\,0\) doesn't match anything in file 'html/tree.h'
```
