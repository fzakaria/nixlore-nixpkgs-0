From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.11.02.03 -> 25.11.09.03
Date: Tue, 11 Nov 2025 04:28:23 +0000
Message-ID: <460564.patch.d509172e86f9@nixpkgs.nixlore.dev>
In-Reply-To: <460564@nixpkgs.nixlore.dev>
References: <460564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460564/commits/d509172e86f92aa0ac29cbca8b77d1c23bccd194
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index b49bc930d789..57fbcc195e8e 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.11.02.03";
-  buildId = "5271"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "79673980d47003d9756b373001a9f57c267acbfb";
+  version = "25.11.09.03";
+  buildId = "5277"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "6a1e895a5fa5ccf2d0ba494d03ffe3280aebd9d9";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-KMGSAIYNlzWK9jvn7QTmxUQRNjn0VQU5kLVzTc9mzf8=";
+    hash = "sha256-Qog5U4MuGm50aULo1U0WcSASH+hEJ1QMyhV6u+1r6jU=";
   };
 
   nativeBuildInputs = [
