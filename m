From: "sudoer777" <sudoer777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: killed due to invalid signature (aarch64-darwin, macOS 27 Beta 4)
Date: Mon, 10 Aug 2026 03:55:27 +0000
Message-ID: <550300.c5235682379@nixpkgs.nixlore.dev>
In-Reply-To: <550300@nixpkgs.nixlore.dev>
References: <550300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550300#issuecomment-5235682379
X-GitHub-Login: sudoer777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check if that fixes the issue for you?

Unfortunately the test still fails the same way

In case it's helpful, it fails here:
```
dist/assets/dz-DaQkHxRa.js                                  123.94 kB <E2><94><82> gzip:  21.61 kB <E2><94><82> map:    149.66 kB
dist/assets/asciidoc-Ve4PFQV2.js                            131.57 kB <E2><94><82> gzip:   9.36 kB <E2><94><82> map:    189.14 kB
dist/assets/mdx-Cmh6b_Ma.js                                 136.16 kB <E2><94><82> gzip:  23.62 kB <E2><94><82> map:    176.74 kB
dist/assets/objective-cpp-CLxacb5B.js                       172.02 kB <E2><94><82> gzip:  30.78 kB <E2><94><82> map:    218.56 kB
dist/assets/javascript-wDzz0qaB.js                          174.88 kB <E2><94><82> gzip:  16.64 kB <E2><94><82> map:    236.09 kB
dist/assets/tsx-COt5Ahok.js                                 175.58 kB <E2><94><82> gzip:  16.63 kB <E2><94><82> map:    236.76 kB
dist/assets/jsx-g9-lgVsj.js                                 177.83 kB <E2><94><82> gzip:  16.75 kB <E2><94><82> map:    239.01 kB
dist/assets/typescript-BPQ3VLAy.js                          181.13 kB <E2><94><82> gzip:  16.15 kB <E2><94><82> map:    244.43 kB
dist/assets/angular-ts-DtEQuh-b.js                          183.86 kB <E2><94><82> gzip:  16.73 kB <E2><94><82> map:    249.41 kB
dist/assets/vue-vine-BoDAl6tE.js                            190.10 kB <E2><94><82> gzip:  18.08 kB <E2><94><82> map:    255.17 kB
dist/assets/dialog-select-directory-v2-DYhQXPhc.js          258.48 kB <E2><94><82> gzip:  74.27 kB <E2><94><82> map:    804.71 kB
dist/assets/wolfram-lXgVvXCa.js                             262.44 kB <E2><94><82> gzip:  77.10 kB <E2><94><82> map:    279.68 kB
dist/assets/wasm-CG6Dc4jp.js                                622.38 kB <E2><94><82> gzip: 231.20 kB <E2><94><82> map:    622.93 kB
dist/assets/cpp-UfJy6YNI.js                                 626.12 kB <E2><94><82> gzip:  44.93 kB <E2><94><82> map:    816.15 kB
dist/assets/emacs-lisp-CXvaQtF9.js                          779.93 kB <E2><94><82> gzip: 196.58 kB <E2><94><82> map:    789.87 kB
dist/assets/ghostty-web-BprCwH4t.js                       1,381.53 kB <E2><94><82> gzip: 426.02 kB <E2><94><82> map:  1,527.16 kB
dist/assets/index-RNwfRk2J.js                             2,738.33 kB <E2><94><82> gzip: 813.23 kB <E2><94><82> map: 11,559.20 kB
<E2><9C><93> built in 12.37s
building opencode-darwin-arm64
Running smoke test: dist/opencode-darwin-arm64/bin/opencode --version
Smoke test failed for opencode-darwin-arm64: ShellError: Failed with exit code 137
 exitCode: 137,
   stdout: "",
   stderr: "",

      at ShellPromise (unknown:75:16)
      at BunShell (unknown:191:35)
```
