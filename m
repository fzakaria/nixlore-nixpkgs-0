From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/53] composefs: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:28 +0000
Message-ID: <514908.patch.a73167a1de02@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/a73167a1de02191fb173f85b9b9510abb1ecb814
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/composefs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
index f9de2e88ea75..a393347d4464 100644
--- a/pkgs/by-name/co/composefs/package.nix
+++ b/pkgs/by-name/co/composefs/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.8";
 
   src = fetchFromGitHub {
-    owner = "containers";
+    owner = "composefs";
     repo = "composefs";
     tag = "v${finalAttrs.version}";
     hash = "sha256-nuQ3R/0eDS58HmN+0iXcYT5EtkY3J257EdtLir5vm4c=";
@@ -96,8 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "File system for mounting container images";
-    homepage = "https://github.com/containers/composefs";
-    changelog = "https://github.com/containers/composefs/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/composefs/composefs";
+    changelog = "https://github.com/composefs/composefs/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       gpl2Only
       asl20
