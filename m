From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] tlclient: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:23 +0000
Message-ID: <568021.patch.a7d510f34be4@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/a7d510f34be4f4c2007d964a9e6c26976f7d7b7b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlclient/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
index b540ddf9f134..16d1e2b0a2be 100644
--- a/pkgs/by-name/tl/tlclient/package.nix
+++ b/pkgs/by-name/tl/tlclient/package.nix
@@ -57,7 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Linux remote desktop client built on open source technology";
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "cendio";
       fullName = "Cendio end-user license agreement";
       url = "https://www.cendio.com/thinlinc/docs/legal/eula";
       free = false;
