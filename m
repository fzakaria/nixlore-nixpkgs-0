From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] recordly: update meta.changelog
Date: Sat, 26 Sep 2026 21:09:21 +0000
Message-ID: <567245.patch.c8267cec9682@nixpkgs.nixlore.dev>
In-Reply-To: <567245@nixpkgs.nixlore.dev>
References: <567245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567245/commits/c8267cec9682f0e8ff093f5fdfc283812d8606aa
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recordly/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/recordly/package.nix b/pkgs/by-name/re/recordly/package.nix
index 2d43121c2dc6..2d5854f66939 100644
--- a/pkgs/by-name/re/recordly/package.nix
+++ b/pkgs/by-name/re/recordly/package.nix
@@ -120,7 +120,7 @@ buildNpmPackage (finalAttrs: {
       point Recordly at a whisper-cli executable under Caption settings.
     '';
     homepage = "https://recordly.dev";
-    changelog = "https://github.com/webadderallorg/Recordly/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/webadderallorg/Recordly/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     mainProgram = "recordly";
     maintainers = with lib.maintainers; [ bittner ];
