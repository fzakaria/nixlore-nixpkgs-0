From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.14 -> 0.10.15
Date: Thu, 04 Dec 2025 09:31:33 +0000
Message-ID: <467617.c3611092890@nixpkgs.nixlore.dev>
In-Reply-To: <467617@nixpkgs.nixlore.dev>
References: <467617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467617#issuecomment-3611092890
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467617`
Commit: `5e47a857c32d10bb3f83eb2f101ad3176a4483da`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- logseq

---

Error logs: `x86_64-linux`

logseq
<pre>11273c8795
&lt;     yargs-parser &quot;^20.2.2&quot;
---
&gt;     yargs-parser &quot;^21.1.1&quot;
11301,11305d8822
&lt;
&lt; yn@3.1.1:
&lt;   version &quot;3.1.1&quot;
&lt;   resolved &quot;https://registry.yarnpkg.com/yn/-/yn-3.1.1.tgz#1e87401a09d767c1d5eab26a6e4c185182d2eb50&quot;
&lt;   integrity sha512-Ux4ygGWsu2c7isFWe8Yu1YluJmqVhxqK2cLXNQA5AcC3QfbGNpM7fu0Y8b/z16pXLnFxZYvWhd3fhBY9DLmC6Q==

ERROR: fetchYarnDeps hash is out of date

The yarn.lock in src is not the same as the in /nix/store/y7rw3ijh4y4bpkp63hlcfkffnn1dxap9-logseq-0.10.15-yarn-deps-root.

To fix the issue:
1. Use `lib.fakeHash` as the fetchYarnDeps hash value
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the fetchYarnDeps hash field
</pre>
