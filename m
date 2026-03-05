From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parallel: Hash mismatch in fixed-output derivation
Date: Thu, 05 Mar 2026 00:03:28 +0000
Message-ID: <496729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496729
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ftpmirror.gnu.org/parallel/parallel-20260122.tar.bz2 has changed contents:

```
$ sha256sum *
831f78e01f3f28ac2441e66b10171562c71a0300353893aa05bbc277f13cc596  parallel-20260122-fresh.tar.bz2
3a62cf79ac2488b41e7781d54ff1fdaa1c526b72e097dd1e7d62ef7abb9d6c3b  parallel-20260122-substituted.tar.bz2
```

I diffed the changes: [parallel-changes.patch](https://github.com/user-attachments/files/25753567/parallel-changes.patch)

Looks like an annual copyright notice update, since only headers and PDF files changed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496729
