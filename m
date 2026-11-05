From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monotonic-alignment-search: 0.2.1 -> 0.2.2
Date: Thu, 05 Nov 2026 05:29:58 +0000
Message-ID: <583475.patch.7faa3dcc9b11@nixpkgs.nixlore.dev>
In-Reply-To: <583475@nixpkgs.nixlore.dev>
References: <583475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583475/commits/7faa3dcc9b11550d1b187416f34c582b5d217985
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/monotonic-alignment-search/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monotonic-alignment-search/default.nix b/pkgs/development/python-modules/monotonic-alignment-search/default.nix
index 261a53d33b6c..ee2363c5e4e2 100644
--- a/pkgs/development/python-modules/monotonic-alignment-search/default.nix
+++ b/pkgs/development/python-modules/monotonic-alignment-search/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "monotonic-alignment-search";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eginhard";
     repo = "monotonic_alignment_search";
     tag = "v${version}";
-    hash = "sha256-XsQDRsgwwlZAmxpsISgNYbrgnMOQIVNvzJV4ZWxswCY=";
+    hash = "sha256-/a/hQW3LjpvbgjK/Z+nDeYkhEoIvdf1tRHesNIL1FWA=";
   };
 
   build-system = [
