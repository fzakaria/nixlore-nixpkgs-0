From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: use lld to avoid trap during linking
Date: Thu, 09 Jul 2026 00:55:34 +0000
Message-ID: <539768.c4920515926@nixpkgs.nixlore.dev>
In-Reply-To: <539768@nixpkgs.nixlore.dev>
References: <539768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539768#issuecomment-4920515926
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sanity checked with:

```
$ ./result/bin/vfkit --help
A hypervisor written in Go using Apple's Virtualization framework to run virtual machines.
                Complete documentation is available at https://github.com/crc-org/vfkit

Usage:
[...]
```
