From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/93] autobrr: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:08 +0000
Message-ID: <516961.patch.e7c5962bf9bd@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/e7c5962bf9bdda2982c6cef3c8baeab6edc6aec3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autobrr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index da4840c2c606..9f2513cbca24 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -25,7 +25,7 @@ let
   };
 
   autobrr-web = stdenvNoCC.mkDerivation {
-    pname = "${pname}-web";
+    pname = "autobrr-web";
     inherit src version;
 
     nativeBuildInputs = [
