From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Wed, 07 Oct 2026 13:10:19 +0000
Message-ID: <563623.c6038639704@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-6038639704
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone patched the bug in the [upstream repo](https://sourceware.org/pipermail/binutils/2025-November/145880.html)
I applied the patch and it works!
```text
--------- Report for 'x86_64-linux' ---------
1 package built:
ghidra-extensions.gnudisassembler

Logs can be found under:
/home/kay/.cache/nixpkgs-review/rev-c0c503c3ddd836f41c57aeea87acaca1745bc3c8-dirty-12/logs
```
