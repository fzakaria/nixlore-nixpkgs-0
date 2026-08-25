From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viceroy: 0.20.1 -> 0.21.0
Date: Tue, 25 Aug 2026 18:53:26 +0000
Message-ID: <556491.patch.491441311c91@nixpkgs.nixlore.dev>
In-Reply-To: <556491@nixpkgs.nixlore.dev>
References: <556491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556491/commits/491441311c91218bbfc54eb0e74bfdac7155dc1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viceroy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/viceroy/package.nix b/pkgs/by-name/vi/viceroy/package.nix
index 29cfe26a82f9..c00cf6cfb0ed 100644
--- a/pkgs/by-name/vi/viceroy/package.nix
+++ b/pkgs/by-name/vi/viceroy/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "viceroy";
-  version = "0.20.1";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "viceroy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8tQtDjw4+A+2e6LRaJtATpnaWa+kaD/9VU5lAW82U0k=";
+    hash = "sha256-7tX6wDGFsCkOPDIzM7fpZzUI2O6aLc6mM/5QIbNo0Tg=";
   };
 
-  cargoHash = "sha256-+ZNvZwcHpez+3eOhsRNwTj3SariGAZhFL1i72Wn1CJ8=";
+  cargoHash = "sha256-kRk0mv89AG7pMxFR6OvVAq0pbOw5czq/PdD2KP6KJmw=";
 
   cargoTestFlags = [
     "--package"
