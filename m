From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.biom-format: 2.1.16 -> 2.1.17
Date: Tue, 02 Sep 2025 13:56:00 +0000
Message-ID: <439566.patch.dc9286b44357@nixpkgs.nixlore.dev>
In-Reply-To: <439566@nixpkgs.nixlore.dev>
References: <439566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439566/commits/dc9286b44357c2ae47ba6c3a4859a93a40bc0c0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biom-format/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/biom-format/default.nix b/pkgs/development/python-modules/biom-format/default.nix
index ddb2f169e264..ed8986c1ef74 100644
--- a/pkgs/development/python-modules/biom-format/default.nix
+++ b/pkgs/development/python-modules/biom-format/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "biom-format";
-  version = "2.1.16";
+  version = "2.1.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "biocore";
     repo = "biom-format";
     tag = version;
-    hash = "sha256-E/6dIN8tdsu6cBVBW/BOeAQwJB9XRRL3flQZSKqIZlc=";
+    hash = "sha256-FjIC21LoqltixBstbbANByjTNxVm/3YCxdWaD9KbOQ0=";
   };
 
   build-system = [
