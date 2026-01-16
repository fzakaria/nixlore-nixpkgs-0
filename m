From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvdlfw-inspect: disable auto-updates
Date: Fri, 16 Jan 2026 14:01:48 +0000
Message-ID: <480702.patch.406b3f3a9d21@nixpkgs.nixlore.dev>
In-Reply-To: <480702@nixpkgs.nixlore.dev>
References: <480702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480702/commits/406b3f3a9d21b08d9c61ccc921e5c9171cd1f208
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvdlfw-inspect/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/nvdlfw-inspect/default.nix b/pkgs/development/python-modules/nvdlfw-inspect/default.nix
index 21a9be48d090..ab7f1db22e2f 100644
--- a/pkgs/development/python-modules/nvdlfw-inspect/default.nix
+++ b/pkgs/development/python-modules/nvdlfw-inspect/default.nix
@@ -11,6 +11,9 @@
   pytestCheckHook,
 }:
 
+# nixpkgs-update: no auto update
+# The bot tries to update the package to the older 0.2 tag
+
 buildPythonPackage (finalAttrs: {
   pname = "nvdlfw-inspect";
   version = "0.2.2";
