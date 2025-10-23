From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdformat-wikilink: 0.2.0 -> 0.3.0
Date: Thu, 23 Oct 2025 11:10:51 +0000
Message-ID: <454853.patch.dc34f40b5de2@nixpkgs.nixlore.dev>
In-Reply-To: <454853@nixpkgs.nixlore.dev>
References: <454853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454853/commits/dc34f40b5de2704be21eb5632f1919e7f6ffaf54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mdformat-wikilink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
index 0c3c119a632b..5378eade888e 100644
--- a/pkgs/development/python-modules/mdformat-wikilink/default.nix
+++ b/pkgs/development/python-modules/mdformat-wikilink/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "mdformat-wikilink";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tmr232";
     repo = "mdformat-wikilink";
     tag = "v${version}";
-    hash = "sha256-KOPh9iZfb3GCvslQeYBgqNaOyqtWi2llkaiWE7nmcJo=";
+    hash = "sha256-tYUF5gNmXjzlf0jQg0tL2ayFGCSFFeYJHkWA6cYLpvI=";
   };
 
   build-system = [ poetry-core ];
