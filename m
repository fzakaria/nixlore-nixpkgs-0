From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailsnitch: 1.4.0 -> 1.5
Date: Sun, 15 Mar 2026 04:32:41 +0000
Message-ID: <499989.patch.8bc516646c09@nixpkgs.nixlore.dev>
In-Reply-To: <499989@nixpkgs.nixlore.dev>
References: <499989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499989/commits/8bc516646c09006ff8eb6e57877a483e6441e602
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailsnitch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailsnitch/package.nix b/pkgs/by-name/ta/tailsnitch/package.nix
index 265f381d9f9a..d2bcb93cd7e2 100644
--- a/pkgs/by-name/ta/tailsnitch/package.nix
+++ b/pkgs/by-name/ta/tailsnitch/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tailsnitch";
-  version = "1.4.0";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "Adversis";
     repo = "tailsnitch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LvAOIDM1YIB4LmOm6zXrzr5SOH7tyF4t79XCLDg6p2Q=";
+    hash = "sha256-5gS9IQfu525ZtNQ74WWLQoqfXPJ2clm3pCz+/Ujmr4Y=";
   };
 
   vendorHash = "sha256-khw9K4sKhubhkccoC4f923Aw2Cj9eKpVqLHZICdkTXw=";
