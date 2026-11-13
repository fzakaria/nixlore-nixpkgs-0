From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omniorb: 4.3.4 -> 4.3.5, python3Packages.omniorbpy: 4.3.2 -> 4.3.5 + sync version with omniorb
Date: Fri, 13 Nov 2026 11:52:08 +0000
Message-ID: <583204.c6852041042@nixpkgs.nixlore.dev>
In-Reply-To: <583204@nixpkgs.nixlore.dev>
References: <583204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583204#issuecomment-6852041042
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the version number in the `name` of `src`? Otherwise we might get false positives

yes:

```
nix eval .#legacyPackages.x86_64-linux.python3Packages.omniorbpy.src.name
"omniORBpy-4.3.5.tar.bz2"
```
