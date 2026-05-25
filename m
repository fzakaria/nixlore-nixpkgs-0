From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juce: 8.0.12 -> 9.0.6
Date: Mon, 25 May 2026 16:24:58 +0000
Message-ID: <524090.patch.16f4d13501c2@nixpkgs.nixlore.dev>
In-Reply-To: <524090@nixpkgs.nixlore.dev>
References: <524090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524090/commits/16f4d13501c29d7c38d6c4710bb4cd7b44df1757
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/juce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
index f9103f3e7dfc..731bce9ff13f 100644
--- a/pkgs/by-name/ju/juce/package.nix
+++ b/pkgs/by-name/ju/juce/package.nix
@@ -44,13 +44,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "juce";
-  version = "8.0.12";
+  version = "9.0.6";
 
   src = fetchFromGitHub {
     owner = "juce-framework";
     repo = "juce";
     tag = finalAttrs.version;
-    hash = "sha256-mq7lpPHbb1uF3o50/UZY9LiT81ACAk9ptHQ98fhdk1Q=";
+    hash = "sha256-uYy1KE1Qj5jeVtNd6dCTiWOqcYKEZ2PE9UY/jFxOJso=";
   };
 
   patches = [
