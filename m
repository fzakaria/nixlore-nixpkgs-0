From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyroscope: 2.4.3 -> 2.4.4
Date: Wed, 02 Dec 2026 00:16:14 +0000
Message-ID: <593978.c7330345930@nixpkgs.nixlore.dev>
In-Reply-To: <593978@nixpkgs.nixlore.dev>
References: <593978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593978#issuecomment-7330345930
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

verified that this builds successfully on my `aarch64-darwin` machine:
```
❯ /nix/store/mzrc300ly2dnp7gq3gvmi50yqykdpidx-pyroscope-2.4.4/bin/pyroscope --version
2026/12/01 19:16:08 maxprocs: Leaving GOMAXPROCS=12: CPU quota undefined
pyroscope, version 2.4.4 (branch: v2.4.4, revision: v2.4.4)
  build user:
  build date:       1970-01-01T00:00:00Z
  go version:       go1.27.4
  platform:         darwin/arm64
  tags:             unknown
```
