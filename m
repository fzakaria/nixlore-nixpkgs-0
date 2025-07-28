From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Mon, 28 Jul 2025 10:06:36 +0000
Message-ID: <426636.c3126505508@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3126505508
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird Doesn't seem like that fixed it?

I still get the following:
```
〉nix build .#renovate
error: builder for '/nix/store/9bvbrq9knl27iir05k34ayjd3sbhwfsr-renovate-41.21.3.drv' failed with exit code 1;
       last 25 log lines:
       > Progress: resolved 770, reused 730, downloaded 0, added 391
       > Progress: resolved 770, reused 730, downloaded 0, added 407
       > Progress: resolved 770, reused 730, downloaded 0, added 424
       > Progress: resolved 770, reused 730, downloaded 0, added 438
       > Progress: resolved 770, reused 730, downloaded 0, added 448
       > Progress: resolved 770, reused 730, downloaded 0, added 466
       > Progress: resolved 770, reused 730, downloaded 0, added 482
       > Progress: resolved 770, reused 730, downloaded 0, added 497
       > Progress: resolved 770, reused 730, downloaded 0, added 512
       > Progress: resolved 770, reused 730, downloaded 0, added 530
       > Progress: resolved 770, reused 730, downloaded 0, added 546
       > Progress: resolved 770, reused 730, downloaded 0, added 561
       > Progress: resolved 770, reused 730, downloaded 0, added 576
       > Progress: resolved 770, reused 730, downloaded 0, added 592
       > Progress: resolved 770, reused 730, downloaded 0, added 608
       > Progress: resolved 770, reused 730, downloaded 0, added 626
       > Progress: resolved 770, reused 730, downloaded 0, added 640
       > Progress: resolved 770, reused 730, downloaded 0, added 657
       > Progress: resolved 770, reused 730, downloaded 0, added 672
       > Progress: resolved 770, reused 730, downloaded 0, added 688
       > Progress: resolved 770, reused 730, downloaded 0, added 705
       > Progress: resolved 770, reused 730, downloaded 0, added 719
       > Progress: resolved 770, reused 730, downloaded 0, added 729
       >  ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/fast-xml-parser/-/fast-xml-parser-4.4.1.tgz.
       > Progress: resolved 770, reused 730, downloaded 0, added 729
       For full logs, run 'nix log /nix/store/9bvbrq9knl27iir05k34ayjd3sbhwfsr-renovate-41.21.3.drv'.
```

With the current latest commit-sha from master (76efb9f313b326ed24dfae33ff0496a6df370e5a)
