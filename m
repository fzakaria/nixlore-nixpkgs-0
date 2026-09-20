From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.gyp: fix homepage
Date: Sun, 20 Sep 2026 03:08:34 +0000
Message-ID: <565116.patch.9a396775715d@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/9a396775715d6048d14cdb9a345e648dfa0b92db
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gyp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gyp/default.nix b/pkgs/development/python-modules/gyp/default.nix
index 9d7fe03783d8..cc57da1c399b 100644
--- a/pkgs/development/python-modules/gyp/default.nix
+++ b/pkgs/development/python-modules/gyp/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage {
   meta = {
     description = "Tool to generate native build files";
     mainProgram = "gyp";
-    homepage = "https://gyp.gsrc.io";
+    homepage = "https://chromium.googlesource.com/external/gyp";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
