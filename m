From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bluetooth-data-tools: 1.29.18 -> 1.29.21
Date: Sat, 15 Aug 2026 09:47:39 +0000
Message-ID: <552933.patch.f7d5be9d9756@nixpkgs.nixlore.dev>
In-Reply-To: <552933@nixpkgs.nixlore.dev>
References: <552933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552933/commits/f7d5be9d9756a2f6d5e07c4dc0316321c7efd262
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bluetooth-data-tools/compare/v1.29.18...v1.29.21

Changelog: https://github.com/Bluetooth-Devices/bluetooth-data-tools/blob/v1.29.21/CHANGELOG.md
---
 .../python-modules/bluetooth-data-tools/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bluetooth-data-tools/default.nix b/pkgs/development/python-modules/bluetooth-data-tools/default.nix
index 0e3ddd271c9f..1130b57f4067 100644
--- a/pkgs/development/python-modules/bluetooth-data-tools/default.nix
+++ b/pkgs/development/python-modules/bluetooth-data-tools/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bluetooth-data-tools";
-  version = "1.29.18";
+  version = "1.29.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bluetooth-data-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hY0b9wJa9qBVDJ+Ve0KhX8TXx770Ep+3sp6+UQrYgJI=";
+    hash = "sha256-rRS/vhj3dfJUHEkZxWZ34ORFmlkLUkOjhSAdTlML29Q=";
   };
 
   # The project can build both an optimized cython version and an unoptimized
