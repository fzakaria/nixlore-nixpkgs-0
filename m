From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-boot: use correct flag for EFI variables
Date: Wed, 22 Jul 2026 16:51:42 +0000
Message-ID: <544611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544611
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 258 changed this flag to a form that takes a boolean. This can be used to force EFI variable enrollment inside chroot and container environments.

https://github.com/systemd/systemd/commit/bbeeea43625d22d2ab92b26ed93378acbad8ca66

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544611
base-commit: a99ebbea5c500657b2b86db273c0a8e7b3f69b8f
