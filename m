From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stim: 1.15.0 -> 1.16.0
Date: Sat, 30 May 2026 17:55:18 +0000
Message-ID: <526052.patch.f66eef4d528c@nixpkgs.nixlore.dev>
In-Reply-To: <526052@nixpkgs.nixlore.dev>
References: <526052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526052/commits/f66eef4d528c160112939173fd5fc6f48ff1dd8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stim/default.nix b/pkgs/development/python-modules/stim/default.nix
index 9818c2b3990a..0a7db11cd2ed 100644
--- a/pkgs/development/python-modules/stim/default.nix
+++ b/pkgs/development/python-modules/stim/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "stim";
-  version = "1.15.0";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "quantumlib";
     repo = "Stim";
     tag = "v${version}";
-    hash = "sha256-Wls7dJkuV/RXnMizwrYOJOKopWEf1r21FKoKHjmpEQ0=";
+    hash = "sha256-M6NtGjbj4tyIR87N6i4JSM4HEOS9sGOvdIm74lEIHAs=";
   };
 
   patches = [
