From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-python-libraries: set pname and version
Date: Tue, 11 Aug 2026 08:18:32 +0000
Message-ID: <551393.patch.07a72c66ff69@nixpkgs.nixlore.dev>
In-Reply-To: <551393@nixpkgs.nixlore.dev>
References: <551393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551393/commits/07a72c66ff69f088f63bb6ea22338e1de3eccd34
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/update-python-libraries/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/up/update-python-libraries/package.nix b/pkgs/by-name/up/update-python-libraries/package.nix
index 0bf7b9b697ee..249733db76de 100644
--- a/pkgs/by-name/up/update-python-libraries/package.nix
+++ b/pkgs/by-name/up/update-python-libraries/package.nix
@@ -9,6 +9,8 @@
 
 runCommand "update-python-libraries"
   {
+    pname = "update-python-libraries";
+    version = "0";
     buildInputs = [
       (python3.withPackages (
         ps: with ps; [
