From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nm-file-secret-agent: enable `trim` by default
Date: Mon, 09 Feb 2026 20:57:59 +0000
Message-ID: <488850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488850
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most users likely use editors that automatically add trailing newlines to files they've edited.
This change spares them the trouble of needing to find out why their password is not accepted.

This might be a breaking change for users whose passwords have leading or trailing white space characters.
Is it worth to add a info about this fact to `nixos/doc/manual/release-notes/rl-2605.section.md`?

@lilioid here the discussed change :slightly_smiling_face: 
(I'm not 100% sure what you've meant with opening this change to a different branch. As long as we don't backport this PR, it will be in 26.05 once released, I think)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488850
base-commit: 1d6dcd1824ceafd3ba1fe27b6316ceedcc31efbb
