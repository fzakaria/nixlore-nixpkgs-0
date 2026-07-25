From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wired: 0.10.6 -> 0.10.7
Date: Sat, 25 Jul 2026 12:36:43 +0000
Message-ID: <545591.patch.f743175bfae3@nixpkgs.nixlore.dev>
In-Reply-To: <545591@nixpkgs.nixlore.dev>
References: <545591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545591/commits/f743175bfae3e33a89dc0670ba1cb78bdc3af7c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wired/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wired/package.nix b/pkgs/by-name/wi/wired/package.nix
index 75eab1ae98d6..d447f36d7c65 100644
--- a/pkgs/by-name/wi/wired/package.nix
+++ b/pkgs/by-name/wi/wired/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wired";
-  version = "0.10.6";
+  version = "0.10.7";
 
   src = fetchFromGitHub {
     owner = "Toqozz";
     repo = "wired-notify";
     tag = finalAttrs.version;
-    hash = "sha256-AWIV/+vVwDZECZ4lFMSFyuyUKJc/gb72PiBJv6lbhnc=";
+    hash = "sha256-tImxEsXDbWczkZwEjR2aGz0FE/UCdzDhPDRGJ80ICpY=";
   };
 
-  cargoHash = "sha256-xE6r8l3d9WAXf4DsGbhEiaeMPs02kXY2dG9dk0/7flQ=";
+  cargoHash = "sha256-oEyyVhA0G17GMrJQ6z/rJgopSolute/qrcC1Qpg+YQU=";
 
   strictDeps = true;
 
