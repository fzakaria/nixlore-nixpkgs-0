From: "dmfrpro" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkflashtool: 6.1 -> 0-unstable-2025-09-30
Date: Sun, 11 Oct 2026 01:42:13 +0000
Message-ID: <572655.patch.c12d1f6869b8@nixpkgs.nixlore.dev>
In-Reply-To: <572655@nixpkgs.nixlore.dev>
References: <572655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572655/commits/c12d1f6869b8d0656a6494fe08d9d11e95e25df5
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to the actively maintained linux-rockchip fork, which adds
support for RK3308, RK3328, RK3528, RK3566/RK3568, RK3588 and RV1106
on top of the stale SourceForge 6.1 snapshot. Also install udev rules
for Rockchip USB devices.
---
[nixlore: this commit changes 54899 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/c12d1f6869b8d0656a6494fe08d9d11e95e25df5.patch
