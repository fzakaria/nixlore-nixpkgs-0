From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snmpen: 1.1.0 -> 1.1.3
Date: Wed, 20 May 2026 07:44:03 +0000
Message-ID: <522167.patch.25e7615f5f6c@nixpkgs.nixlore.dev>
In-Reply-To: <522167@nixpkgs.nixlore.dev>
References: <522167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522167/commits/25e7615f5f6ca24309d336057da3e79989fb1959
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fabaff/snmpen/compare/1.1.0...1.1.3

Changelog: https://github.com/affolter-engineering/snmpen/blob/refs/tags/1.1.3/CHANGELOG.md
---
 pkgs/by-name/sn/snmpen/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sn/snmpen/package.nix b/pkgs/by-name/sn/snmpen/package.nix
index e97f1acec472..69831d510718 100644
--- a/pkgs/by-name/sn/snmpen/package.nix
+++ b/pkgs/by-name/sn/snmpen/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "snmpen";
-  version = "1.1.0";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabaff";
     repo = "snmpen";
     tag = finalAttrs.version;
-    hash = "sha256-PH1kUnDOiiE7ouEkhd1+TuIBziB2uxCVnmiEkCgQma0=";
+    hash = "sha256-XJP+f5Ahizxgk80B0896sbE6JeNB0Bm7aafwJsFaHYY=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
@@ -38,8 +38,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "SNMP Enumeration tool";
-    homepage = "https://github.com/fabaff/snmpen";
-    changelog = "https://github.com/fabaff/snmpen/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    homepage = "https://github.com/affolter-engineering/snmpen";
+    changelog = "https://github.com/affolter-engineering/snmpen/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "snmpen";
