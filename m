From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shadow: 4.20.3 -> 4.20.4
Date: Sun, 22 Nov 2026 21:28:00 +0000
Message-ID: <591862.patch.274b00fa7461@nixpkgs.nixlore.dev>
In-Reply-To: <591862@nixpkgs.nixlore.dev>
References: <591862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591862/commits/274b00fa746168ee8e9fc5f2291b84dc8a795643
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index edc318bd2e98..7da78f0868ce 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadow";
-  version = "4.20.3";
+  version = "4.20.4";
 
   src = fetchFromGitHub {
     owner = "shadow-maint";
     repo = "shadow";
     tag = finalAttrs.version;
-    hash = "sha256-BD0EWOhpFyNeb4WDcLQNmUYWcXthe4o7WV4sG8kJB7E=";
+    hash = "sha256-GQEKnH3un4TYhmyDBdBKTw2gry62tmG/M6l4j8N6PR0=";
   };
 
   outputs = [
