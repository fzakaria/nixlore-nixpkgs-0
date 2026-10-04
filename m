From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: 9.14 -> 9.18
Date: Sun, 04 Oct 2026 01:17:14 +0000
Message-ID: <569309.c5975321207@nixpkgs.nixlore.dev>
In-Reply-To: <569309@nixpkgs.nixlore.dev>
References: <569309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569309#issuecomment-5975321207
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569309`
Commit: `17e20b84b7344b7afd4fb2fc9a1d3cd4b80353fe`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- pgadmin4
- pgadmin4-desktopmode

---

pgadmin4
<pre>
92% [0] sealing ...rocessing CopyPlugin

92% [0] sealing ...ocessing ...erPlugin
&lt;--- Last few GCs ---&gt;

[1904:0x5555592e6000]    93333 ms: Mark-Compact 2031.4 (2062.1) -&gt; 2025.1 (2062.6) MB, pooled: 4 MB, 834.54 / 0.00 ms  (average mu = 0.187, current mu = 0.051) allocation failure; scavenge might not succeed
[1904:0x5555592e6000]    94103 ms: Mark-Compact (reduce) 2032.7 (2062.9) -&gt; 2027.5 (2049.9) MB, pooled: 0 MB, 673.06 / 0.00 ms  (+ 1.3 ms in 9 steps since start of marking, biggest step 1.1 ms, walltime since start of marking 680 ms) (average mu = 0.160,
FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----

 1: 0x5555559c6298  [webpack]
 2: 0x55555575692a node::OOMErrorHandler(char const*, v8::OOMDetails const&amp;) [webpack]
 3: 0x555555d92c08  [webpack]
 4: 0x5555560a2147  [webpack]
 5: 0x5555560ba61a  [webpack]
 6: 0x555556080d91  [webpack]
 7: 0x555556052249  [webpack]
 8: 0x555556614d7d  [webpack]
 9: 0x7fffd3e769b6 </pre>

pgadmin4-desktopmode
<pre>92% [0] sealing asset processing

92% [0] sealing ...rocessing CopyPlugin

92% [0] sealing ...ocessing ...erPlugin
&lt;--- Last few GCs ---&gt;

[2019:0x5555592e6000]    92259 ms: Mark-Compact 2024.8 (2056.8) -&gt; 2019.1 (2076.1) MB, pooled: 0 MB, 814.17 / 0.00 ms  (average mu = 0.320, current mu = 0.201) allocation failure; scavenge might not succeed
[2019:0x5555592e6000]    93229 ms: Mark-Compact (reduce) 2029.3 (2076.1) -&gt; 2025.7 (2051.1) MB, pooled: 0 MB, 248.19 / 0.00 ms  (+ 529.2 ms in 153 steps since start of marking, biggest step 6.0 ms, walltime since start of marking 852 ms) (average mu = 0.2
FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----

 1: 0x5555559c6298  [webpack]
 2: 0x55555575692a node::OOMErrorHandler(char const*, v8::OOMDetails const&amp;) [webpack]
 3: 0x555555d92c08  [webpack]
 4: 0x5555560a2147  [webpack]
 5: 0x5555560ba61a  [webpack]
 6: 0x555555fd2ec5  [webpack]
 7: 0x55555661486f  [webpack]
 8: 0x7fffd3e769b6 </pre>
