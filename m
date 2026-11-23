From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vita3k: enable on aarch64-linux
Date: Mon, 23 Nov 2026 21:37:05 +0000
Message-ID: <592277.patch.b15ffab63e99@nixpkgs.nixlore.dev>
In-Reply-To: <592277@nixpkgs.nixlore.dev>
References: <592277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592277/commits/b15ffab63e99e6c8d0540b80b87ef7a8bff4398c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/vi/vita3k/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index 50598d77e8a0..1107512533c2 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -122,7 +122,10 @@ clangStdenv.mkDerivation (finalAttrs: {
     homepage = "https://vita3k.org/";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ ekisu ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     mainProgram = "Vita3K";
   };
 })
