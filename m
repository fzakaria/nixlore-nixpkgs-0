From: "Stel Clementine" <dev@stelclementine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp: add missing runtime dependency usbutils (#423866)
Date: Mon, 12 Jan 2026 15:42:41 +0000
Message-ID: <479395.patch.10813d98359c@nixpkgs.nixlore.dev>
In-Reply-To: <479395@nixpkgs.nixlore.dev>
References: <479395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479395/commits/10813d98359c6659ce106b36aeecc240b833504c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dfb143ed84e029c8300e586c412f9bfb4f9659de)
---
 pkgs/tools/misc/tlp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index d89d12f1b735..0b84d03b2a4f 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -19,6 +19,7 @@
   smartmontools,
   systemd,
   udevCheckHook,
+  usbutils,
   util-linux,
   x86_energy_perf_policy,
   # RDW only works with NetworkManager, and thus is optional with default off
@@ -103,6 +104,7 @@ stdenv.mkDerivation rec {
           perl
           smartmontools
           systemd
+          usbutils
           util-linux
         ]
         ++ lib.optional enableRDW networkmanager
