From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-mono: add yvnth as maintainer
Date: Fri, 23 Oct 2026 15:01:33 +0000
Message-ID: <577910.patch.228e9d6b874e@nixpkgs.nixlore.dev>
In-Reply-To: <577910@nixpkgs.nixlore.dev>
References: <577910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577910/commits/228e9d6b874ee6c6f4a21a562d0c522ab297b1f4
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-mono/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jetbrains-mono/package.nix b/pkgs/by-name/je/jetbrains-mono/package.nix
index e0dfc010a425..65e049197793 100644
--- a/pkgs/by-name/je/jetbrains-mono/package.nix
+++ b/pkgs/by-name/je/jetbrains-mono/package.nix
@@ -46,7 +46,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://jetbrains.com/mono/";
     changelog = "https://github.com/JetBrains/JetBrainsMono/blob/v${finalAttrs.src.tag}/Changelog.md";
     license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ vinnymeller ];
+    maintainers = with lib.maintainers; [
+      vinnymeller
+      yvnth
+    ];
     platforms = lib.platforms.all;
   };
 })
