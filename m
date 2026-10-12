From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] podman, docker: use systemdLibs with compression support
Date: Mon, 12 Oct 2026 11:27:42 +0000
Message-ID: <573159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573159
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be reverted on staging where we changed systemdLibs to always be built
with compression enabled.

See https://github.com/NixOS/nixpkgs/pull/569814#discussion_r4246906182

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573159
base-commit: 111ccced4751168b1daa8758af9a75aed7fa7938
