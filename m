From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: enable libudev support in userspace
Date: Sat, 24 Oct 2026 01:25:49 +0000
Message-ID: <578121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578121
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add systemdLibs to the userspace build so libudev support is enabled for vdev auto-online and auto-replace. Keep systemdMinimal for the vdev_id executable helper.

Validated strict parse, formatting, actual ZFS userspace derivation evaluation, and native libudev header/library/context use with systemdLibs. Existing libudev-enabled native qualification is retained separately; no complete current-master package rebuild is claimed.

AI assistance: OpenAI Codex (GPT-6, GPT-6 Luna).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578121
base-commit: b6eedcc61339be4c1a3b16e93f90c8905d1d9722
