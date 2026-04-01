From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediasynclite: 0.4.2 -> 0.4.3
Date: Wed, 01 Apr 2026 20:24:37 +0000
Message-ID: <505804.patch.b7b5afb657c4@nixpkgs.nixlore.dev>
In-Reply-To: <505804@nixpkgs.nixlore.dev>
References: <505804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505804/commits/b7b5afb657c4274faf84458ec0b9d91a5897a839
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediasynclite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
index fb18b8f47f30..e1aba2d0295b 100644
--- a/pkgs/by-name/me/mediasynclite/package.nix
+++ b/pkgs/by-name/me/mediasynclite/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mediasynclite";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "iBroadcastMediaServices";
     repo = "MediaSyncLiteLinux";
     rev = finalAttrs.version;
-    hash = "sha256-ToSkR6tPJMBCcj1NUBAywKjCAPlpmh+ngIopFrT2PIA=";
+    hash = "sha256-vnajWmQfKJ3ff/O4IROXiRAKEGu/6EMX9/oApwcwoaU=";
   };
 
   buildInputs = [
