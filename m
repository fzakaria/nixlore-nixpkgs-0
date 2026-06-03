From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.6.1 -> 1.7.0
Date: Wed, 03 Jun 2026 14:01:04 +0000
Message-ID: <525790.c4613149375@nixpkgs.nixlore.dev>
In-Reply-To: <525790@nixpkgs.nixlore.dev>
References: <525790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525790#issuecomment-4613149375
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh.  I built it locally on aarch64-linux without issue issue when I merged this.

```
 Compiling tuwunel v1.7.0 (/build/source/src/main)
```

This is the step that always takes the longest in the build.  On Hetzner's smallest ARM64 VM, it takes about 4h to complete.

I am traveling at the moment, so I won't have a chance to do any debugging until this weekend.
