From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.93rel2 -> 2.93
Date: Tue, 09 Jun 2026 20:48:15 +0000
Message-ID: <528905.r4462346886@nixpkgs.nixlore.dev>
In-Reply-To: <528905@nixpkgs.nixlore.dev>
References: <528905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528905#pullrequestreview-4462346886
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does it build for you? It doesn't for me:

```
$ nix-build -A dnsmasq
this derivation will be built:
  /nix/store/yq9rmvz01lp8bsfxqd0azd1hl5qic9wa-dnsmasq-2.93.drv
building '/nix/store/yq9rmvz01lp8bsfxqd0azd1hl5qic9wa-dnsmasq-2.93.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/9zbfwnwqc7rqdnnfh1z7947kv8r1l6k6-dnsmasq-2.93.tar.xz
source root is dnsmasq-2.93
setting SOURCE_DATE_EPOCH to timestamp 1780573642 of file "dnsmasq-2.93/trust-anchors.conf"
Running phase: patchPhase
applying patch /nix/store/0mx10agf79wb24ki62axpqiak2wb1yph-CVE-2026-6507.patch
patching file src/rfc2131.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/rfc2131.c.rej
error: Cannot build '/nix/store/yq9rmvz01lp8bsfxqd0azd1hl5qic9wa-dnsmasq-2.93.drv'.
 ```
