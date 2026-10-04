From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-musicfox: fix license
Date: Sun, 04 Oct 2026 09:41:56 +0000
Message-ID: <570104.patch.403db676a520@nixpkgs.nixlore.dev>
In-Reply-To: <570104@nixpkgs.nixlore.dev>
References: <570104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570104/commits/403db676a5208e18621276e00dcc21ed08888420
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/go/go-musicfox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-musicfox/package.nix b/pkgs/by-name/go/go-musicfox/package.nix
index 0b1a6e032323..a1fb200e0e37 100644
--- a/pkgs/by-name/go/go-musicfox/package.nix
+++ b/pkgs/by-name/go/go-musicfox/package.nix
@@ -48,7 +48,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Terminal netease cloud music client written in Go";
     homepage = "https://github.com/anhoder/go-musicfox";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "musicfox";
     maintainers = with lib.maintainers; [
       zendo
