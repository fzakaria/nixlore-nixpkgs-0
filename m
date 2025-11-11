From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapzap: 6.2.2 -> 6.2.3.1
Date: Tue, 11 Nov 2025 14:23:13 +0000
Message-ID: <460672.patch.0c8f0649a0e3@nixpkgs.nixlore.dev>
In-Reply-To: <460672@nixpkgs.nixlore.dev>
References: <460672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460672/commits/0c8f0649a0e366d8e44e76d1428e3156fb70d98e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapzap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index 7b1ed9aa1a51..998e08f12548 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zapzap";
-  version = "6.2.2";
+  version = "6.2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rafatosta";
     repo = "zapzap";
     tag = version;
-    hash = "sha256-pbRq+gYKGEezKkjkn8wbYtgaChfiEczWy0e/Dp5gTF8=";
+    hash = "sha256-vJmk68jpUdX3Plv0b9I9FeRjrelNuwtVBTmNcfUZG20=";
   };
 
   nativeBuildInputs = [
