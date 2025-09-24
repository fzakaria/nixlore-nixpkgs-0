From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nchat: 5.9.15 -> 5.10.15
Date: Wed, 24 Sep 2025 08:49:55 +0000
Message-ID: <445063.r3261846621@nixpkgs.nixlore.dev>
In-Reply-To: <445063@nixpkgs.nixlore.dev>
References: <445063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445063#pullrequestreview-3261846621
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

On darwin:
```
nchat> [ 21%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/check.cpp.o
nchat> Undefined symbols for architecture x86_64:
nchat>   "_SecTrustCopyCertificateChain", referenced from:
nchat>       _crypto/x509/internal/macos.x509_SecTrustCopyCertificateChain_trampoline.abi0 in libcgowm.a(go.o)
nchat> ld: symbol(s) not found for architecture x86_64
nchat> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
nchat> make[2]: *** [lib/wmchat/CMakeFiles/wmchat.dir/build.make:106: lib/libwmchat.dylib] Error 1
nchat> make[1]: *** [CMakeFiles/Makefile2:2666: lib/wmchat/CMakeFiles/wmchat.dir/all] Error 2
nchat> make[1]: *** Waiting for unfinished jobs....
```
