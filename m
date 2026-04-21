From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: 0.0.20 -> 0.0.21
Date: Tue, 21 Apr 2026 06:27:07 +0000
Message-ID: <510038.c4286363394@nixpkgs.nixlore.dev>
In-Reply-To: <510038@nixpkgs.nixlore.dev>
References: <510038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510038#issuecomment-4286363394
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510038`
Commit: [`4969d2ba5f132bbac30bbe348fd05ad12af2437a`](https://github.com/NixOS/nixpkgs/commit/4969d2ba5f132bbac30bbe348fd05ad12af2437a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4969d2ba5f132bbac30bbe348fd05ad12af2437a..pull/510038/head))
Merge: [`4b0784d38a857006d37af3477ae743e2f44de8d7`](https://github.com/NixOS/nixpkgs/commit/4b0784d38a857006d37af3477ae743e2f44de8d7)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/24707498831

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gnss-sdr

---

Error logs: `aarch64-linux`

gnss-sdr
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/yjz2bzjg08k04qn7y7iidcxq0v5xz0lx-fix_libcpu_features_install_path.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 1344 (offset 30 lines).
Hunk #2 succeeded at 1354 (offset 30 lines).
Hunk #3 succeeded at 1385 (offset 30 lines).
Hunk #4 succeeded at 1398 (offset 30 lines).
Hunk #5 succeeded at 1417 (offset 30 lines).
Hunk #6 succeeded at 1436 (offset 30 lines).
Hunk #7 succeeded at 1449 (offset 30 lines).
Hunk #8 succeeded at 1457 (offset 30 lines).
applying patch /nix/store/x2pv24zyi7cva1y7i5azc3gkp699n6iz-boost1.90.diff
patching file CMakeLists.txt
Hunk #1 succeeded at 810 (offset 23 lines).
patching file src/core/libs/CMakeLists.txt
Hunk #1 FAILED at 102.
1 out of 1 hunk FAILED -- saving rejects to file src/core/libs/CMakeLists.txt.rej
patching file src/core/monitor/CMakeLists.txt
Hunk #1 FAILED at 44.
1 out of 1 hunk FAILED -- saving rejects to file src/core/monitor/CMakeLists.txt.rej</pre>
