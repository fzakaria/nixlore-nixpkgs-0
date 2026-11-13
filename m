From: "zmberber" <zmberber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exactaudiocopy: fetch cygwin DLL from the Internet Archive
Date: Fri, 13 Nov 2026 18:53:00 +0000
Message-ID: <587799.c6862063407@nixpkgs.nixlore.dev>
In-Reply-To: <587799@nixpkgs.nixlore.dev>
References: <587799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587799#issuecomment-6862063407
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test with

```sh
NIXPKGS_ALLOW_UNFREE=1 nix-build "https://github.com/NixOS/nixpkgs/archive/refs/pull/587799/head.tar.gz" -A exactaudiocopy
```

works for me, didn't try everything, but the cygwin hash stays the same, so there really should be no difference at all.
