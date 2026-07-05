From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo5: 0.10.1 -> 0.13.1
Date: Sun, 05 Jul 2026 16:15:43 +0000
Message-ID: <528947.c4886700369@nixpkgs.nixlore.dev>
In-Reply-To: <528947@nixpkgs.nixlore.dev>
References: <528947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528947#issuecomment-4886700369
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528947`
Commit: `b9c3c15cf0301df4672204b3c3bdc35eac501cd9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- solo5

---

solo5
<pre>GEN noexecstack.s
OBJCOPY solo5_stub.o
GEN noexecstack.h
AS cpu_vectors_x86_64.o
AS virtio/boot.o
AS xen/boot.o
AS xen/hypercall_page.o
LD solo5_spt.o
LD solo5_hvt.o
LD solo5_muen.o
LD solo5_virtio.o
OBJCOPY solo5_spt.o
LD solo5_xen.o
OBJCOPY solo5_hvt.o
OBJCOPY solo5_muen.o
OBJCOPY solo5_virtio.o
OBJCOPY solo5_xen.o
make[1]: Leaving directory &#x27;/build/solo5-v0.12.0/bindings&#x27;
HOSTLINK solo5-elftool
make[1]: Leaving directory &#x27;/build/solo5-v0.12.0/elftool&#x27;</pre>
