From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave, brave-origin: CI does not request maintainers as reviewers by default
Date: Thu, 19 Nov 2026 14:26:29 +0000
Message-ID: <590481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590481
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at recent Brave PRs, I found that our CI unfortunately doesn't request the other maintainers as reviewers by default. I'm assuming that's because simple version bump PRs only touches the source nix files (`brave.nix`/`brave-origin.nix`).

Normally this would only be a quality of life issue, but because of the importance of browser PRs being reviewed and merged in a timely manner, I'm opening this issue.

Example PRs without automatic review requests:
- #590103
- #587478 (reviews manually requested)
- #586496 (reviews manually requested)


#### Mentions
brave maintainers: @buckley310 @bachp @JeffLabonte @uskudnik @rachalaraj
CI team: @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590481
