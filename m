From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-25.11] cockpit: 359 -> 360
Date: Sat, 11 Apr 2026 01:04:27 +0000
Message-ID: <508804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508804
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #508054 to release-25.11.

The stable branch is missing some intermediate cockpit backports, so the incoming cherry-pick was given precedence when resolving the conflict.

## Things done

- [x] Cherry-picked the upstream commit with git cherry-pick -x
- [ ] Built on platform(s)
- [ ] Tested, as applicable
- [ ] Ran nixpkgs-review on this PR
- [ ] Tested execution of all binary files, usually in ./result/bin/
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508804
base-commit: 040d0d17f15957e4a08f14abfa3032cd96cc82fe
