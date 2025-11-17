From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.11.09.03 -> 25.11.15.08
Date: Mon, 17 Nov 2025 22:59:05 +0000
Message-ID: <462727.patch.77cb21f62bde@nixpkgs.nixlore.dev>
In-Reply-To: <462727@nixpkgs.nixlore.dev>
References: <462727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462727/commits/77cb21f62bde40c1b47ebea0e093b02412a6cedc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 57fbcc195e8e..8b8934b1f44e 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.11.09.03";
-  buildId = "5277"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "6a1e895a5fa5ccf2d0ba494d03ffe3280aebd9d9";
+  version = "25.11.15.08";
+  buildId = "5295"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "bd7c18567da8705787eeb1ba2a3890afb9482de9";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-Qog5U4MuGm50aULo1U0WcSASH+hEJ1QMyhV6u+1r6jU=";
+    hash = "sha256-FFm/Crwy2AfOk+OCDnqLsNv4srW/445iW4VbL+mmMWM=";
   };
 
   nativeBuildInputs = [
