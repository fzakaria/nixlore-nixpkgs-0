From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.transip: 1.0.0 -> 1.0.1
Date: Sun, 23 Nov 2025 21:36:06 +0000
Message-ID: <464389.patch.166c5c48ac96@nixpkgs.nixlore.dev>
In-Reply-To: <464389@nixpkgs.nixlore.dev>
References: <464389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464389/commits/166c5c48ac9624b5fc7513708c09be56964b4257
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/transip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/transip/package.nix b/pkgs/by-name/oc/octodns/providers/transip/package.nix
index 1dd1add7c08f..cda582e8397a 100644
--- a/pkgs/by-name/oc/octodns/providers/transip/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/transip/package.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "octodns-transip";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-transip";
     tag = "v${version}";
-    hash = "sha256-mqrMzPnUSavSTiyjbLKQuwuwuE2Ghk94EXccpOpWLlM=";
+    hash = "sha256-O9KhHjCdRt5lejwEqpv0OCwIXaqWVc2/u4ghzbYMiBA=";
   };
 
   build-system = [
