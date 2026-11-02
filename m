From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] element-*: unify descriptions
Date: Mon, 02 Nov 2026 13:11:56 +0000
Message-ID: <582228.patch.7cb770a59724@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/7cb770a59724ba74b83a18dc4fff262d7e1960cb
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the existence of element-desktop and element-call confusing
(thought "Do I need both?"). Change the descriptions to hopefully
make things clearer.

(cherry picked from commit de65fb49471f27ce7584415cbe48f71e1bc7cf1e)
---
 pkgs/by-name/el/element-call/package.nix          | 2 +-
 pkgs/by-name/el/element-desktop/package.nix       | 2 +-
 pkgs/by-name/el/element-web-unwrapped/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 9ebaf4596707..577faea2ada1 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     changelog = "https://github.com/element-hq/element-call/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/element-hq/element-call";
-    description = "Group calls powered by Matrix";
+    description = "Matrix client for group calls on the web";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       bartoostveen
diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 5bc24b283187..8ecf282b3a1c 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -189,7 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Feature-rich client for Matrix.org";
+    description = "Matrix client for desktop";
     homepage = "https://element.io/";
     changelog = "https://github.com/element-hq/element-web/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.agpl3Plus;
diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
index 601628ed64f3..b4f402715efb 100644
--- a/pkgs/by-name/el/element-web-unwrapped/package.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = { inherit element-call-component; };
 
   meta = {
-    description = "Glossy Matrix collaboration client for the web";
+    description = "Matrix client for the web";
     homepage = "https://element.io/";
     changelog = "https://github.com/element-hq/element-web/blob/v${finalAttrs.version}/CHANGELOG.md";
     teams = [ lib.teams.matrix ];
