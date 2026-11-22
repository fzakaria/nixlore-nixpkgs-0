From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gamemac: 0.8.328 -> 0.8.613
Date: Sun, 22 Nov 2026 19:49:06 +0000
Message-ID: <591823.patch.4ae07f04aa76@nixpkgs.nixlore.dev>
In-Reply-To: <591823@nixpkgs.nixlore.dev>
References: <591823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591823/commits/4ae07f04aa7623dd117a41ab63b327c35a70860a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/gamemac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gamemac/package.nix b/pkgs/by-name/ga/gamemac/package.nix
index 4e0bd43b621a..efeb84d71835 100644
--- a/pkgs/by-name/ga/gamemac/package.nix
+++ b/pkgs/by-name/ga/gamemac/package.nix
@@ -8,12 +8,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gamemac";
-  version = "0.8.328";
+  version = "0.8.613";
 
   src = fetchurl {
     name = "GameHub_en_${finalAttrs.version}.dmg";
-    url = "https://gamehub-cdn.masnet.cn/uploads/upgrade/20260618/b616a96780c249a789d95f7b897333cb.dmg";
-    hash = "sha256-uo/kr9PAFREfbkXX9hpJJNT6OZDv3jnOuZgc2fwtSyM=";
+    url = "https://gamehub-cdn.masnet.cn/uploads/upgrade/20260921/4627fea6e1294a11951abf805754b28a.dmg";
+    hash = "sha256-STawGSPxfFnnFEhT+XN/ehC8uSZ9LyVyJ8SW43Oh8oo=";
   };
 
   strictDeps = true;
