From: "bpopovych" <bpopovych@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdb on darwin
Date: Wed, 28 Jan 2026 21:47:06 +0000
Message-ID: <483562.c3814099015@nixpkgs.nixlore.dev>
In-Reply-To: <483562@nixpkgs.nixlore.dev>
References: <483562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483562#issuecomment-3814099015
X-GitHub-Login: bpopovych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in upstream: https://sourceware.org/git/?p=binutils-gdb.git;a=patch;h=dece3865c2d6420e8193598a33e8a9cd71598547

But after applying this patch another error occurs when building gdb:

`checking for sys/stat.h... ../../opcodes/z80-dis.c:807:41: error: 'sprintf' is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead. [-Werror,-Wdeprecated-declarations]`
