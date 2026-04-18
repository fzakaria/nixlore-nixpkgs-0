From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkYaziPlugin: Allow to specify dependencies
Date: Sat, 18 Apr 2026 06:40:06 +0000
Message-ID: <511091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511091
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original discussion: https://github.com/NixOS/nixpkgs/pull/508938#discussion_r3104732456

We might want to add the ability to have dependencies in `mkYaziPlugin`, for example the newly added `yafg` plugin depends on `ripgrep` and `fzf`, which it does not pull in.

It might be worth to have, what do you think?

CC Yazi maintainers: @eljamm @khaneliman @linsui @uncenter @xyenon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511091
