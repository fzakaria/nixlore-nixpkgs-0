From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alertmanager-gotify-bridge: 2.3.2 -> 2.3.3
Date: Tue, 17 Nov 2026 14:57:00 +0000
Message-ID: <589548.patch.72e58361b916@nixpkgs.nixlore.dev>
In-Reply-To: <589548@nixpkgs.nixlore.dev>
References: <589548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589548/commits/72e58361b916cdffe491682c5bc35654199fe02d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alertmanager-gotify-bridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
index 816c23e7e3ed..d53e3844ec1f 100644
--- a/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
+++ b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "alertmanager-gotify-bridge";
-  version = "2.3.2";
+  version = "2.3.3";
 
   src = fetchFromGitHub {
     owner = "DRuggeri";
     repo = "alertmanager_gotify_bridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jG4SC+go6ZxdV1RtLJjZdL4I8jLayY5JKK8mlMDD2pE=";
+    hash = "sha256-gE2S4acervLsZauhkadWTbXjrdz5VhleedgPVxvvLps=";
   };
 
-  vendorHash = "sha256-EjsfY8Ys0Fd99sx7OsZ2jcstdVloqDQQj5xfoIVSX9E=";
+  vendorHash = "sha256-84eYyrEnkEfl3JRQhsTympMOJ6apKEaWQMAWzkaHDXE=";
 
   ldflags = [
     "-s"
