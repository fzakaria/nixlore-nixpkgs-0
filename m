From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkcal: 0.7.32 -> 0.7.33
Date: Thu, 28 May 2026 23:34:24 +0000
Message-ID: <522919.r4385486415@nixpkgs.nixlore.dev>
In-Reply-To: <522919@nixpkgs.nixlore.dev>
References: <522919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522919#pullrequestreview-4385486415
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522919`
Commit: `df0084ec0bc8030ab36020f734f0c0515aeca77e`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- lomiri.lomiri
- lomiri.lomiri-calendar-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- mkcal
- mkcal.dev
- mkcal.doc
- qtorganizer-mkcal

---

All `.passthru.tests` of all rebuilt packages (eventually) passed. I'll see about migrating at least `mkcal` to the qt major version package scopes and init'ing a Qt6 version on the next release, which should *hopefully* have any Qt6 issues fully resolved.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
