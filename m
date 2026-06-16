From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-display: 24.5.2 -> 26.6.0
Date: Tue, 16 Jun 2026 00:42:54 +0000
Message-ID: <532009.r4502377590@nixpkgs.nixlore.dev>
In-Reply-To: <532009@nixpkgs.nixlore.dev>
References: <532009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532009#pullrequestreview-4502377590
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/AyatanaIndicators/ayatana-indicator-display/blob/26.6.0/ChangeLog

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532009`
Commit: `bd252246151f74547af88ab1f2b24abce808ece0`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ayatana-indicator-display

---

All `.passthru.tests` of all rebuilt packages were run manually, and passed.

Looks like the VM test with Lomiri fails to scroll the indicator list, so the indicator's icon isn't visible? But the same thing happens on current master. Probably fine…

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
