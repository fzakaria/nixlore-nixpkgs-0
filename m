From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qcengine: 0.51.0 -> 0.52.0
Date: Mon, 17 Aug 2026 10:39:26 +0000
Message-ID: <553611.patch.59bf2e57361f@nixpkgs.nixlore.dev>
In-Reply-To: <553611@nixpkgs.nixlore.dev>
References: <553611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553611/commits/59bf2e57361fc813f7a1c91e29634760f4411ab7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qcengine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qcengine/default.nix b/pkgs/development/python-modules/qcengine/default.nix
index 17abdccda8d3..ffa8031cd7d1 100644
--- a/pkgs/development/python-modules/qcengine/default.nix
+++ b/pkgs/development/python-modules/qcengine/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "qcengine";
-  version = "0.51.0";
+  version = "0.52.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-I6Ei0TIylYWordjNAj0wXAxMH1Ayv4p6siJz4F18TA0=";
+    hash = "sha256-K9zJPTOkOot5n0fYFS7DtK4CND6X2h7LZW10HIzpMOg=";
   };
 
   build-system = [
