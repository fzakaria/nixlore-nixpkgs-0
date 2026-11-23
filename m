From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vita3k: add iedame to maintainers
Date: Mon, 23 Nov 2026 21:37:07 +0000
Message-ID: <592277.patch.1e98e54a65be@nixpkgs.nixlore.dev>
In-Reply-To: <592277@nixpkgs.nixlore.dev>
References: <592277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592277/commits/1e98e54a65be79d8748fd512727968a94cdf97aa
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/vi/vita3k/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index 72cd57b5a1d1..77ec4379ceb3 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -162,7 +162,10 @@ clangStdenv.mkDerivation (finalAttrs: {
     description = "Experimental PlayStation Vita emulator";
     homepage = "https://vita3k.org/";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ ekisu ];
+    maintainers = with lib.maintainers; [
+      ekisu
+      iedame
+    ];
     platforms = [
       "aarch64-darwin"
       "aarch64-linux"
