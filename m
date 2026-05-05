From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/93] backrest: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:12 +0000
Message-ID: <516961.patch.42ae919f128d@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/42ae919f128dba1ae74f4ce595c4545bb74efc96
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backrest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 5e0c610ead51..325cbfd3799b 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -27,7 +27,7 @@ let
 
   frontend = stdenv.mkDerivation (finalAttrs: {
     inherit version;
-    pname = "${pname}-webui";
+    pname = "backrest-webui";
     src = "${src}/webui";
 
     nativeBuildInputs = [
