From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gemmi: 0.7.4 -> 0.7.5
Date: Thu, 23 Apr 2026 03:49:40 +0000
Message-ID: <495820.c4301605773@nixpkgs.nixlore.dev>
In-Reply-To: <495820@nixpkgs.nixlore.dev>
References: <495820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495820#issuecomment-4301605773
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495820`
Commit: `15d0d82ff1941dbf8161b1f2334bb919a4f97ccb`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- gemmi (python313Packages.gemmi)
- python313Packages.meeko
- python313Packages.meeko.dist
- python314Packages.gemmi
- python314Packages.meeko
- python314Packages.meeko.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- gemmi (python313Packages.gemmi)
- python313Packages.meeko
- python313Packages.meeko.dist
- python314Packages.gemmi
- python314Packages.meeko
- python314Packages.meeko.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python314Packages.meeko
- python314Packages.meeko.dist

  :white_check_mark: 4 packages built:

- gemmi (python313Packages.gemmi)
- python313Packages.meeko
- python313Packages.meeko.dist
- python314Packages.gemmi

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.meeko
- python313Packages.meeko.dist

  :white_check_mark: 4 packages built:

- gemmi (python313Packages.gemmi)
- python314Packages.gemmi
- python314Packages.meeko
- python314Packages.meeko.dist

---

Error logs: `x86_64-darwin`

python314Packages.meeko
<pre>warning: error: unable to download &#x27;https://cache.nixos.org/z844gdbwhhabjdqhg360zp12222szfwa.narinfo&#x27;: Timeout was reached (28) Operation too slow. Less than 1 bytes/sec transferred the last 300 seconds; retrying in 578 ms
warning: error: unable to download &#x27;https://cache.nixos.org/zfxwzkb0n8imvs77j5nrc6cnli04x7bj.narinfo&#x27;: Timeout was reached (28) Operation too slow. Less than 1 bytes/sec transferred the last 300 seconds; retrying in 655 ms
warning: error: unable to download &#x27;https://cache.nixos.org/v9f406bm82wvf5r8gw446nlx6ccazcja.narinfo&#x27;: Timeout was reached (28) Operation too slow. Less than 1 bytes/sec transferred the last 300 seconds; retrying in 1332 ms
warning: error: unable to download &#x27;https://cache.nixos.org/skjsk3qp6dhww2rib3j38y90bqwkyjfk.narinfo&#x27;: Timeout was reached (28) Operation too slow. Less than 1 bytes/sec transferred the last 300 seconds; retrying in 1373 ms
warning: error: unable to download &#x27;https://cache.nixos.org/vd8mi38rxhyg6virf9yghx8pdlpmfgbj.narinfo&#x27;: Timeout was reached (28) Operation too slow. Less than 1 bytes/sec transferred the last 300 seconds; retrying in 1349 ms
warning: error: unable to download &#x27;https://cache.nixos.org/vbbk2kn6x7d8amlq7gms44ah9qfmcfig.narinfo&#x27;: Timeout was reached (28) Operation too slow. Less than 1 bytes/sec transferred the last 300 seconds; retrying in 1188 ms
warning: error: unable to download &#x27;https://cache.nixos.org/vzkkp1wmivhp8gar74z9pkrv1iihwvhh.narinfo&#x27;: Failed sending data to the peer (55) OpenSSL SSL_read: OpenSSL/3.6.1: error:0A000126:SSL routines::unexpected eof while reading, errno 0; retrying in 1186 ms
warning: error: unable to download &#x27;https://cache.nixos.org/xvbqfixm1shdagaai0d8n7qvijx0vs9v.narinfo&#x27;: Failed sending data to the peer (55) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 0; retrying in 1350 ms
warning: error: unable to download &#x27;https://cache.nixos.org/z844gdbwhhabjdqhg360zp12222szfwa.narinfo&#x27;: Failed sending data to the peer (55) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 0; retrying in 1133 ms
warning: error: unable to download &#x27;https://cache.nixos.org/zfxwzkb0n8imvs77j5nrc6cnli04x7bj.narinfo&#x27;: Failed sending data to the peer (55) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 0; retrying in 1186 ms
warning: error: unable to download &#x27;https://cache.nixos.org/v9f406bm82wvf5r8gw446nlx6ccazcja.narinfo&#x27;: Failed sending data to the peer (55) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 0; retrying in 2321 ms
warning: error: unable to download &#x27;https://cache.nixos.org/skjsk3qp6dhww2rib3j38y90bqwkyjfk.narinfo&#x27;: Failed sending data to the peer (55) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 0; retrying in 2328 ms
warning: error: unable to download &#x27;https://cache.nixos.org/vbbk2kn6x7d8amlq7gms44ah9qfmcfig.narinfo&#x27;: Failed sending data to the peer (55) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 0; retrying in 2034 ms
warning: error: unable to download &#x27;https://cache.nixos.org/vd8mi38rxhyg6virf9yghx8pdlpmfgbj.narinfo&#x27;: Failed sending data to the peer (55) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 0; retrying in 2719 ms
warning: error: unable to download &#x27;https://cache.nixos.org/wg5bllldj056sbcq0kvqzzinc95fwdkc.narinfo&#x27;: Timeout was reached (28) Recv failure: Connection reset by peer; retrying in 1036 ms
warning: error: unable to download &#x27;https://cache.nixos.org/z844gdbwhhabjdqhg360zp12222szfwa.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15002 milliseconds; retrying in 2798 ms
warning: error: unable to download &#x27;https://cache.nixos.org/vzkkp1wmivhp8gar74z9pkrv1iihwvhh.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15002 milliseconds; retrying in 2318 ms
warning: error: unable to download &#x27;https://cache.nixos.org/zfxwzkb0n8imvs77j5nrc6cnli04x7bj.narinfo&#x27;: Timeout was reached (28) Operation timed out after 15001 milliseconds with 0 bytes received; retrying in 2587 ms
warning: error: unable to download &#x27;https://cache.nixos.org/xvbqfixm1shdagaai0d8n7qvijx0vs9v.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15002 milliseconds; retrying in 2147 ms
error: unexpected end-of-file</pre>

---

Error logs: `aarch64-darwin`

python313Packages.meeko
<pre>warning: error: unable to download &#x27;https://cache.nixos.org/9ymzrrgirciq9wa05md0bmqw7z0s7qap.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15002 milliseconds; retrying in 340 ms
warning: error: unable to download &#x27;https://cache.nixos.org/sxgi15xy8jy85q49gm1cry90081npg3g.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15001 milliseconds; retrying in 302 ms
warning: error: unable to download &#x27;https://cache.nixos.org/sxgi15xy8jy85q49gm1cry90081npg3g.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15002 milliseconds; retrying in 513 ms
warning: error: unable to download &#x27;https://cache.nixos.org/9ymzrrgirciq9wa05md0bmqw7z0s7qap.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15000 milliseconds; retrying in 697 ms
warning: error: unable to download &#x27;https://cache.nixos.org/sxgi15xy8jy85q49gm1cry90081npg3g.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15001 milliseconds; retrying in 1085 ms
warning: error: unable to download &#x27;https://cache.nixos.org/9ymzrrgirciq9wa05md0bmqw7z0s7qap.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15002 milliseconds; retrying in 1176 ms
warning: error: unable to download &#x27;https://cache.nixos.org/sxgi15xy8jy85q49gm1cry90081npg3g.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15003 milliseconds; retrying in 2661 ms
warning: error: unable to download &#x27;https://cache.nixos.org/9ymzrrgirciq9wa05md0bmqw7z0s7qap.narinfo&#x27;: Timeout was reached (28) Resolving timed out after 15001 milliseconds; retrying in 2219 ms
error: unexpected end-of-file</pre>
