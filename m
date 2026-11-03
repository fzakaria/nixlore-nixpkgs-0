From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 03 Nov 2026 21:11:05 +0000
Message-ID: <565635.c6615528020@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6615528020
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Succeeds on master... it's because of the GO_EXTLINK_ENABLED change. Technically dynamic to static is cross-compiling.. I guess now we know why that's there!
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565635 --package pkgsStatic.treefmt --package pkgsStatic.hello-go --package pkgsStatic.neo-cowsay`
Commit: `2afd837088347aac28f67d02721be01a588f03b3`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pkgsStatic.treefmt

  ✅ 2 packages built:

- pkgsStatic.hello-go
- pkgsStatic.neo-cowsay

---

pkgsStatic.treefmt
<pre>net(.text): relocation target getaddrinfo not defined
net(.text): relocation target free not defined
net(.text): relocation target freeaddrinfo not defined
net(.text): relocation target gai_strerror not defined
runtime/cgo(.text): relocation target stderr not defined
runtime/cgo(.text): relocation target fwrite not defined
runtime/cgo(.text): relocation target vfprintf not defined
runtime/cgo(.text): relocation target fputc not defined
runtime/cgo(.text): relocation target abort not defined
runtime/cgo(.text): relocation target pthread_mutex_lock not defined
runtime/cgo(.text): relocation target pthread_cond_wait not defined
runtime/cgo(.text): relocation target pthread_mutex_unlock not defined
runtime/cgo(.text): relocation target pthread_key_create not defined
runtime/cgo(.text): relocation target stderr not defined
runtime/cgo(.text): relocation target fprintf not defined
runtime/cgo(.text): relocation target abort not defined
runtime/cgo(.text): relocation target pthread_setspecific not defined
runtime/cgo(.text): relocation target pthread_cond_broadcast not defined
runtime/cgo(.text): relocation target pthread_create not defined
/nix/store/fkz7zn1a0yiryf9kri2yh1s12k1sv557-go-1.26.10/share/go/pkg/tool/linux_amd64/link: too many errors</pre>
