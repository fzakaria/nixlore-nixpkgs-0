From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages_{4,5}.eggDerivation: move env variables into env
Date: Tue, 17 Feb 2026 13:09:07 +0000
Message-ID: <491384.c3914622037@nixpkgs.nixlore.dev>
In-Reply-To: <491384@nixpkgs.nixlore.dev>
References: <491384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491384#issuecomment-3914622037
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491384`
Commit: `bdf6477108865a812a7f54f20a757a9377b8ec80`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- chickenPackages_5.chickenEggs.mdh

  :white_check_mark: 8 packages built:

- chickenPackages_5.chickenEggs.epoxy
- chickenPackages_5.chickenEggs.expat
- chickenPackages_5.chickenEggs.ezxdisp
- chickenPackages_5.chickenEggs.gl-math
- chickenPackages_5.chickenEggs.gl-type
- chickenPackages_5.chickenEggs.gl-utils
- chickenPackages_5.chickenEggs.glls
- chickenPackages_5.chickenEggs.noise

---

Error logs: `x86_64-linux`

chickenPackages_5.chickenEggs.mdh
<pre>      |                              ^~~~~~~~~  ~
/build/mdh-0.3/bmgsubs.c:223:17: note: declared here
  223 |         char   *gotamatch();
      |                 ^~~~~~~~~
/build/mdh-0.3/bmgsubs.c: In function &#x27;gotamatch&#x27;:
/build/mdh-0.3/bmgsubs.c:347:1: error: number of arguments doesn&#x27;t match prototype
  347 | {
      | ^
/build/mdh-0.3/bmgsubs.c:223:17: error: prototype declaration
  223 |         char   *gotamatch();
      |                 ^~~~~~~~~
/build/mdh-0.3/bmgsubs.c:361:17: error: too many arguments to function &#x27;action&#x27;; expected 0, have 2
  361 |             if (action(result, pos))
      |                 ^~~~~~ ~~~~~~

Error: shell command terminated with non-zero exit status 256: &#x27;gcc&#x27; &#x27;/build/mdh-0.3/bmgsubs.c&#x27; -o &#x27;/build/mdh-0.3/bmgsubs.o&#x27; -c  &#x27;-fno-strict-aliasing&#x27; &#x27;-fwrapv&#x27; &#x27;-DHAVE_CHICKEN_CONFIG_H&#x27; &#x27;-DC_ENABLE_PTABLES&#x27; &#x27;-Os&#x27; &#x27;-fomit-frame-pointer&#x27; &#x27;-fPIC&#x27; &#x27;-DPIC&#x27; &#x27;-DC_SHARED&#x27; &#x27;-I/build/mdh-0.3&#x27; &#x27;-w&#x27; &#x27;-DNATIVE_SHARED&#x27; &#x27;-I.&#x27; &#x27;-D_FILE_OFFSET_BITS=64&#x27; &#x27;-D_LARGEFILE_SOURCE&#x27; &#x27;-I/nix/store/bb0wzg4nird2yni5yv1nbp1bjbg7a0jf-chicken-5.4.0/include/chicken&#x27;

Error: shell command terminated with nonzero exit code
256
&quot;sh /build/mdh-0.3/mdh.build.sh&quot;</pre>
