From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: copy closure to `--target-host` while building
Date: Sat, 11 Jul 2026 08:29:13 +0000
Message-ID: <540668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540668
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey,
would be nice if `nixos-rebuild-ng` would begin copy the closure to `--target-host` while building the system config in parallel.
the current behavior is that the build of all store objects need to finish and only after that copying of the closure to the remote target host begins, usually via ssh.

best regard
jonas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540668
