From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "maintainers: init kaynetik"
Date: Fri, 10 Apr 2026 05:15:40 +0000
Message-ID: <508528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508528
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#505665

(**edit**: To clarify, I am not against kaynetik from being added as maintainer for any of these packages. This is only a matter of whether the *method* in #505665 was proper.)

I was notified of this PR that was merged about a week ago. I believe this was merged without proper consideration from existing maintainers,  affects many important packages, and adds someone who is fairly new to the ecosystem.

Notably, adding someone to `meta.maintainers` is not risk-free: It allows use of the merge bot for anything under `pkgs/by-name` to merge r-ryantm auto updates. I don't think anything @kaynetik has specifically done anything wrong, but they have shown a pretty alarming haphazardness for some recent actions (requesting committership extremely early, and self-adding as maintainer for 19 packages without, I believe, fully understanding the consequences) that's exactly the kind of thing you should not do with nixpkgs-merge-bot.

I appreciate your well-intention to help. Even if you're not listed under `meta.maintainers` you can still send package update PRs and test any PRs you come across.

With regards to whether to revert or not, I would appreciate if existing maintainers of these packages could chime in about your thoughts.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508528
base-commit: 822bb2a0c5e163f93784a41d62414cea365d6dc4
