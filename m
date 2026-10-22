From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbit-manage: 4.13.0 -> 4.14.0
Date: Thu, 22 Oct 2026 11:18:06 +0000
Message-ID: <577288.patch.e56130c55c22@nixpkgs.nixlore.dev>
In-Reply-To: <577288@nixpkgs.nixlore.dev>
References: <577288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577288/commits/e56130c55c222ae91e57bb10a4153f77482140b8
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbit-manage/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qb/qbit-manage/package.nix b/pkgs/by-name/qb/qbit-manage/package.nix
index 8a233bd85b98..c0693d0e68d7 100644
--- a/pkgs/by-name/qb/qbit-manage/package.nix
+++ b/pkgs/by-name/qb/qbit-manage/package.nix
@@ -8,13 +8,13 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qbit-manage";
-  version = "4.13.0";
+  version = "4.14.0";
 
   src = fetchFromGitHub {
     owner = "StuffAnThings";
     repo = "qbit_manage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Btj6Lavz5vcCURDKy7OTdEonTD5jwBbAwSMzK06lK3o=";
+    hash = "sha256-1wiNvmGtt1tP+x5blzsPabAlLOOImy+HIsRGmUq0QoM=";
   };
 
   pyproject = true;
@@ -40,11 +40,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     uvicorn
   ];
 
-  pythonRelaxDeps = [
-    "bencode.py"
-    "humanize"
-  ];
-
   passthru = {
     updateScript = nix-update-script { };
     tests = {
