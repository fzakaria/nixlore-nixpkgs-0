From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailsnitch: 1.5 -> 1.6
Date: Thu, 03 Sep 2026 11:48:35 +0000
Message-ID: <559511.patch.730c36daea87@nixpkgs.nixlore.dev>
In-Reply-To: <559511@nixpkgs.nixlore.dev>
References: <559511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559511/commits/730c36daea876d1ec5a32002e866ba4b64f25717
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailsnitch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailsnitch/package.nix b/pkgs/by-name/ta/tailsnitch/package.nix
index d2bcb93cd7e2..f0d0ae29c5e6 100644
--- a/pkgs/by-name/ta/tailsnitch/package.nix
+++ b/pkgs/by-name/ta/tailsnitch/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tailsnitch";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "Adversis";
     repo = "tailsnitch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5gS9IQfu525ZtNQ74WWLQoqfXPJ2clm3pCz+/Ujmr4Y=";
+    hash = "sha256-b0++CFdOvdD99jszz6KZl7tKxGM0vAajPH9FAN8EIi0=";
   };
 
-  vendorHash = "sha256-khw9K4sKhubhkccoC4f923Aw2Cj9eKpVqLHZICdkTXw=";
+  vendorHash = "sha256-4K3I714F6gIG26W1Z7CpBNIGiJVg2VNfBuUbEN1+R2E=";
 
   ldflags = [
     "-w"
