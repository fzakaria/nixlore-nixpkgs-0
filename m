From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tt-perf-report: 1.2.4 -> 1.5.0
Date: Sat, 11 Jul 2026 01:08:48 +0000
Message-ID: <540567.patch.71a6aee93bf3@nixpkgs.nixlore.dev>
In-Reply-To: <540567@nixpkgs.nixlore.dev>
References: <540567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540567/commits/71a6aee93bf32d6fccabbd2a0a28111bd6729aaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tt-perf-report/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tt-perf-report/default.nix b/pkgs/development/python-modules/tt-perf-report/default.nix
index 56a46ee9b8f2..37c2f16b0385 100644
--- a/pkgs/development/python-modules/tt-perf-report/default.nix
+++ b/pkgs/development/python-modules/tt-perf-report/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tt-perf-report";
-  version = "1.2.4";
+  version = "1.5.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "tenstorrent";
     repo = "tt-perf-report";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cSlQ9Byv9LzKc4gS3QLeq3bHdmIVpl8AeK3Gh0mNDAQ=";
+    hash = "sha256-SWv2LLxx8NhNKerJerFpdJ766cQUz1L2qPuQaH2iFjI=";
   };
 
   build-system = [
