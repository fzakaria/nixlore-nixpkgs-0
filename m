From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Fri, 26 Jun 2026 03:50:37 +0000
Message-ID: <535399.c4806201580@nixpkgs.nixlore.dev>
In-Reply-To: <535399@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#issuecomment-4806201580
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The patch confirmed didn't work, sadly.
> 
> In which sense? It doesn't apply or the app doesn't work with it applied? Did it apply when you vendored the patch?

My vendored patch didn't apply ( probably due to caching ) despite being included, and I was under the impression it worked, now with fetchpatch, results in this:
```bash
bitwarden-desktop-2026.6.0-npm-deps> patching file package-lock.json
bitwarden-desktop-2026.6.0-npm-deps> Hunk #1 succeeded at 81 with fuzz 2.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #3 FAILED at 6944.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #4 FAILED at 7020.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #5 succeeded at 5291 (offset -1864 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #6 succeeded at 5355 (offset -1864 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #7 FAILED at 7249.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #8 FAILED at 7275.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #9 FAILED at 7292.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #10 FAILED at 19390.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #11 succeeded at 16162 with fuzz 2 (offset -3504 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #12 succeeded at 16954 (offset -3106 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #13 succeeded at 16971 (offset -3106 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #14 succeeded at 17001 (offset -3106 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #15 FAILED at 20251.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #16 FAILED at 20338.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #17 FAILED at 20367.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #18 succeeded at 18457 (offset -3472 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #19 succeeded at 18482 (offset -3472 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #20 FAILED at 24809.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #21 succeeded at 21222 (offset -3631 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #22 FAILED at 24925.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #23 succeeded at 21586 (offset -3623 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #24 succeeded at 21605 (offset -3623 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #25 succeeded at 21631 (offset -3623 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #26 succeeded at 21688 (offset -3620 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #27 succeeded at 21874 (offset -3620 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #28 succeeded at 21992 (offset -3620 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #29 FAILED at 27477.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #30 FAILED at 27487.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #31 FAILED at 30578.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #32 FAILED at 30596.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #33 succeeded at 32395 with fuzz 2 (offset -5093 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #34 FAILED at 37636.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #35 succeeded at 35608 with fuzz 1 (offset -5341 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #36 FAILED at 42422.
bitwarden-desktop-2026.6.0-npm-deps> Hunk #37 FAILED at 44998.
bitwarden-desktop-2026.6.0-npm-deps> 18 out of 37 hunks FAILED -- saving rejects to file package-lock.json.rej
bitwarden-desktop-2026.6.0-npm-deps> patching file package-lock.json
bitwarden-desktop-2026.6.0-npm-deps> Hunk #2 succeeded at 5130 (offset -586 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #3 succeeded at 5234 (offset -586 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #4 succeeded at 14925 (offset -600 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #5 succeeded at 18364 (offset -600 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #6 succeeded at 21542 (offset -620 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #7 succeeded at 23546 (offset -620 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #8 succeeded at 23761 (offset -620 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #9 succeeded at 34290 (offset -616 lines).
bitwarden-desktop-2026.6.0-npm-deps> Hunk #10 succeeded at 43760 (offset -590 lines).
bitwarden-desktop-2026.6.0-npm-deps> patching file package.json
bitwarden-desktop-2026.6.0-npm-deps> Hunk #1 succeeded at 53 with fuzz 2.
bitwarden-desktop-2026.6.0-npm-deps> patching file package.json
```
from:
```nix
    (fetchpatch2 {
      url = "https://patch-diff.githubusercontent.com/raw/bitwarden/clients/pull/20448.patch";
      hash = "sha256-6puP5XH8/LFPtst4/hBlHz2ZmKB+4bkGDY3qTk65sOo=";
    })
```
