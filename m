From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsign: 1.0.8 -> 1.1.1
Date: Thu, 23 Jul 2026 20:13:58 +0000
Message-ID: <545004.c5062927037@nixpkgs.nixlore.dev>
In-Reply-To: <545004@nixpkgs.nixlore.dev>
References: <545004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545004#issuecomment-5062927037
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ ldd result/bin/zsign
	linux-vdso.so.1 (0x000077021ec00000)
	libssl.so.3 => /nix/store/wn3g9b8f6m2z4ig76lipaijxgkf0pi1m-openssl-3.6.3/lib/libssl.so.3 (0x000077021ea65000)
	libcrypto.so.3 => /nix/store/wn3g9b8f6m2z4ig76lipaijxgkf0pi1m-openssl-3.6.3/lib/libcrypto.so.3 (0x000077021e200000)
	libminizip.so.1 => /nix/store/5knxx8722fm7k73kmy619n9vd39qmf44-minizip-1.3.2/lib/libminizip.so.1 (0x000077021ea55000)
	libstdc++.so.6 => /nix/store/0iv8glcslgfcgn371lbjr5jjw5a6cqir-gcc-15.3.0-lib/lib/libstdc++.so.6 (0x000077021de00000)
	libm.so.6 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libm.so.6 (0x000077021e95b000)
	libgcc_s.so.1 => /nix/store/0iv8glcslgfcgn371lbjr5jjw5a6cqir-gcc-15.3.0-lib/lib/libgcc_s.so.1 (0x000077021e92e000)
	libc.so.6 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6 (0x000077021da00000)
	libdl.so.2 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libdl.so.2 (0x000077021e929000)
	libpthread.so.0 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libpthread.so.0 (0x000077021e924000)
	libz.so.1 => /nix/store/78x9i5x1wpqw4kq0h39b8f35abcv156h-zlib-1.3.2/lib/libz.so.1 (0x000077021e903000)
	/nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/ld-linux-x86-64.so.2 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib64/ld-linux-x86-64.so.2 (0x000077021ec02000)
```
