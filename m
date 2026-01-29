From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.7 -> 1.3.8
Date: Thu, 29 Jan 2026 12:56:40 +0000
Message-ID: <485025.r3722536322@nixpkgs.nixlore.dev>
In-Reply-To: <485025@nixpkgs.nixlore.dev>
References: <485025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485025#pullrequestreview-3722536322
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built and tested on `x86_64-linux`

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485025`
Commit: `e6cf37e9ed84c291ff47d143ddbe05d42b5c9fbc`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- equibop
- windmill

  :white_check_mark: 9 packages built:

- bun
- duplicati
- gitlab-duo
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- surrealist

---

Error logs: `x86_64-linux`

windmill
<pre>cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/tap-d66443f67cc9b6ef.tap.f67e57ed9ad70ae3-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/tap-d66443f67cc9b6ef.tap.f67e57ed9ad70ae3-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/wyz-ddb9b10d36f7061e.wyz.65b4e62c3aeea1b-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/wyz-ddb9b10d36f7061e.wyz.65b4e62c3aeea1b-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_git_sync-c50c44ed4e8da144.9collp7gnsmdre6xxsvcgfecd.1b7s84w.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_git_sync-c50c44ed4e8da144.9collp7gnsmdre6xxsvcgfecd.1b7s84w.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/hmac-03002018cd71cbc2.hmac.45a3150fba8563e-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/hmac-03002018cd71cbc2.hmac.45a3150fba8563e-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/unwind-4af85ea32ea63685.unwind.102e24a2be29a17e-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/unwind-4af85ea32ea63685.unwind.102e24a2be29a17e-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/cfg_if-746ab91d45de14ae.cfg_if.7aeb5cc0d9d476cc-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/cfg_if-746ab91d45de14ae.cfg_if.7aeb5cc0d9d476cc-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/fnv-d6b54c36b6c49fc1.fnv.e240e33163a2c552-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/fnv-d6b54c36b6c49fc1.fnv.e240e33163a2c552-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/gemm-a6eacc173ec8edf1.gemm.7411c8549a093ff9-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/gemm-a6eacc173ec8edf1.gemm.7411c8549a093ff9-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/crc-2cbcea48c445189e.crc.5d628ba0f10b0aa7-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/crc-2cbcea48c445189e.crc.5d628ba0f10b0aa7-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/num-7d4afbae98aba032.num.4af048aef0e5b74-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/num-7d4afbae98aba032.num.4af048aef0e5b74-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/cfg_if-e10f1b70504a5eb1.cfg_if.964fc212c22c504c-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/cfg_if-e10f1b70504a5eb1.cfg_if.964fc212c22c504c-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/subtle-93858be1a93eea5c.subtle.aa050db41f04dfa1-cgu.0.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/subtle-93858be1a93eea5c.subtle.aa050db41f04dfa1-cgu.0.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_common-2fbad6f61161a09c.d0bbawm82ks1bifhosuuzu50v.0qry5ua.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_common-2fbad6f61161a09c.d0bbawm82ks1bifhosuuzu50v.0qry5ua.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_common-2fbad6f61161a09c.4sds5nxhy8htcjx7x3zfgpjtc.0qry5ua.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_common-2fbad6f61161a09c.4sds5nxhy8htcjx7x3zfgpjtc.0qry5ua.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_common-2fbad6f61161a09c.68vloqlwsyp677qdxvr1a7iip.0qry5ua.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_common-2fbad6f61161a09c.68vloqlwsyp677qdxvr1a7iip.0qry5ua.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_common-2fbad6f61161a09c.1naq140ilhu1in3r1dihnkoxq.0qry5ua.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_common-2fbad6f61161a09c.1naq140ilhu1in3r1dihnkoxq.0qry5ua.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_parser_py_imports-10b5560da89337fe.ak6gto9jn3ioyarfq0pdbptxa.1d0zu8k.rcgu.o.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/windmill_parser_py_imports-10b5560da89337fe.ak6gto9jn3ioyarfq0pdbptxa.1d0zu8k.rcgu.o.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/work-products.bin&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/incremental/windmill-0apqd44826sm1/s-hfaxp9hqtp-1gs4rax-f2fyn4nkmngrk5eoz138tm47y/work-products.bin&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/windmill&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/windmill&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/windmill.d&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/windmill.d&#x27;: No space left on device</pre>

---

ig the failed buidls are a me problem :D

Reviewed-by: thilobillerbeck <thilobillerbeck@users.noreply.github.com>
