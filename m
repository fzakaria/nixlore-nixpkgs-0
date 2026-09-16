From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri: 0.5.0 -> 0.6.1
Date: Wed, 16 Sep 2026 22:17:40 +0000
Message-ID: <534100.c5705367248@nixpkgs.nixlore.dev>
In-Reply-To: <534100@nixpkgs.nixlore.dev>
References: <534100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534100#issuecomment-5705367248
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534100`
Commit: `a40518f338045089bee5bc3c47910fbf96ac9dcf`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lomiri.lomiri
- lomiri.lomiri-session

---

Needed to revert #562239 to get the DE environment for the VM tests fully build. `nixosTests.lomiri.desktop-ayatana-indicator-power` *should* pass, but the OCR strugges to find the on-screen text - might patch the indicator's text so there's more unique strings that it can look for, or even a specific colour. Everything else passed without issues on my end.
