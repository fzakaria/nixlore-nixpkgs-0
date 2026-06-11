From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "replaceVarsWith: properly set pname, version"
Date: Thu, 11 Jun 2026 10:58:45 +0000
Message-ID: <530700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530700
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#528305

Breaks stdenv, e.g. python3Minimal, where the build fails with

```
find: ‘nuke-refs’: No such file or directory
```

Feel free to requeue, after fixing the now obvious regressions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530700
base-commit: d79bba9a914e3039123d7d9591cb150ad1c732c7
