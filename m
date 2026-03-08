From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.10.6 -> 0.11.4
Date: Sun, 08 Mar 2026 21:17:36 +0000
Message-ID: <497646.r3912036649@nixpkgs.nixlore.dev>
In-Reply-To: <497646@nixpkgs.nixlore.dev>
References: <497646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497646#pullrequestreview-3912036649
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍 Thanks for that PR (and sorry for not being super active updating appflowy). The app runs and builds nearly flawlessly.

The thing is that as for the previous releases, the audio embed is still broken, and I have mixed feelings about landing an update that doesn't fully work (even though I acknowledge it's been a while since appflowy has been updated in nixpkgs) 🫤. Moreover, the code on their repo has not been updated since roughly the end of Q4 2025, so I'm not sure if we can still maintain the current licence in the meta section of the package 🤷...

Lastly it would be better to just import `libgbm` instead of `mesa`. It is true that `mesa` contains `libgbm`, but it's a bit overkill.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497646`
Commit: `8945ca62f02ae344410f951cefe423d5d4b519c3`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- appflowy
- nixpkgs-manual
