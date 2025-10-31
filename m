From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.64.2 -> 2.65.0dev1
Date: Fri, 31 Oct 2025 12:12:16 +0000
Message-ID: <457222.patch.f93eab236138@nixpkgs.nixlore.dev>
In-Reply-To: <457222@nixpkgs.nixlore.dev>
References: <457222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457222/commits/f93eab236138e8b4973c4fbc527808dafef741ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index c505bdb229b2..79b93f2b87a4 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -10,7 +10,7 @@
   copyDesktopItems,
 }:
 let
-  version = "2.64.2";
+  version = "2.65.0dev1";
 in
 python3Packages.buildPythonApplication rec {
   inherit version;
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication rec {
     owner = "pyfa-org";
     repo = "Pyfa";
     tag = "v${version}";
-    hash = "sha256-82zXMcIQPXTjMnKwhfpkm2apwDXLwKpbyglah6yHz/E=";
+    hash = "sha256-xP/YrHg/XF2UWqXwkDMbsZv+NlRjxoaZhYJJbMuZiRE=";
   };
 
   desktopItems = [
