From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Fri, 20 Mar 2026 13:17:55 +0000
Message-ID: <501635.c4097920532@nixpkgs.nixlore.dev>
In-Reply-To: <501635@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#issuecomment-4097920532
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501635`
Commit: `faa3676663396087d13bb856f82c1763491b2250`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pince

---

Error logs: `x86_64-linux`

pince
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a840lp90gshbcbi9v05s48r8i4qn55xg-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tr/tr.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/vqaaa69wyrp0kzb7a6anr0jjl6c7sib5-set-gdb-path.patch
patching file GUI/Settings/settings.py
patching file GUI/Widgets/Settings/Settings.py
patching file PINCE.py
Hunk #1 FAILED at 334.
Hunk #2 FAILED at 1426.
Hunk #3 succeeded at 1518 (offset -6 lines).
2 out of 3 hunks FAILED -- saving rejects to file PINCE.py.rej
patching file libpince/debugcore.py
Hunk #1 FAILED at 498.
1 out of 1 hunk FAILED -- saving rejects to file libpince/debugcore.py.rej
patching file libpince/utils.py
Hunk #1 succeeded at 924 (offset 43 lines).
patching file tr/tr.py</pre>
