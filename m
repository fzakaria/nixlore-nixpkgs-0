From: "drafolin" <derg@drafolin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tonearm: 1.2.0 -> 1.4.0
Date: Wed, 04 Mar 2026 09:23:14 +0000
Message-ID: <496523.patch.17c16e53af43@nixpkgs.nixlore.dev>
In-Reply-To: <496523@nixpkgs.nixlore.dev>
References: <496523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496523/commits/17c16e53af43d169fbce65dd66a08b2f38ecafa4
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tonearm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
index 98d0a99ba9e2..d63aa6788920 100644
--- a/pkgs/by-name/to/tonearm/package.nix
+++ b/pkgs/by-name/to/tonearm/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGoModule,
+  buildGo126Module,
   cairo,
   copyDesktopItems,
   fetchFromGitea,
@@ -38,17 +38,17 @@ let
     ];
   };
 in
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "tonearm";
-  version = "1.2.0";
+  version = "1.4.0";
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "dergs";
     repo = "Tonearm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2on27z3BRf63gjs3NKmF9H0Le7hBdaHRUp8WQgFs3QU=";
+    hash = "sha256-tfnJiEJD0SWKxi5MjGbDLVe80niMcMHpzNaOM1SNEQo=";
   };
-  vendorHash = "sha256-j+7cobxVGNuZFYeRn5ad7XT4um8WNWE1byFo7qo9zK0=";
+  vendorHash = "sha256-/pUSUfOt5heiObZNQRlZjN1a+j9JocB43F9072pyLjw=";
 
   ldflags = [
     "-X \"codeberg.org/dergs/tonearm/internal/ui.Version=${finalAttrs.version}\""
