From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/53] ossf: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:31 +0000
Message-ID: <514908.patch.47389bb2ad05@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/47389bb2ad05e81cc5521ae40d0e62ec661455f4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cve-bin-tool/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index 2efbf33f0390..07ca4a07e60c 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -45,7 +45,7 @@ buildPythonApplication rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "intel";
+    owner = "ossf";
     repo = "cve-bin-tool";
     tag = "v${version}";
     hash = "sha256-pv8XjKjZBUw5FmmUn1dakGeS1uw2xzF3wSIZOYQ2/3c=";
@@ -109,8 +109,8 @@ buildPythonApplication rec {
 
   meta = {
     description = "CVE Binary Checker Tool";
-    homepage = "https://github.com/intel/cve-bin-tool";
-    changelog = "https://github.com/intel/cve-bin-tool/releases/tag/${src.tag}";
+    homepage = "https://github.com/ossf/cve-bin-tool";
+    changelog = "https://github.com/ossf/cve-bin-tool/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
