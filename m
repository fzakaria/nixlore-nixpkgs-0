From: "Shardul Baral" <shardul@baral.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yabai: remove inactive maintainer
Date: Sun, 12 Jul 2026 12:54:41 +0000
Message-ID: <541032.patch.5cfd76ff6e7b@nixpkgs.nixlore.dev>
In-Reply-To: <541032@nixpkgs.nixlore.dev>
References: <541032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541032/commits/5cfd76ff6e7b33ba1eb433b84247db6b15dd8f58
X-GitHub-Login: shardulbee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yabai/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
index 8837ae986b08..3f2e417939d3 100644
--- a/pkgs/by-name/ya/yabai/package.nix
+++ b/pkgs/by-name/ya/yabai/package.nix
@@ -106,7 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "yabai";
     maintainers = with lib.maintainers; [
       cmacrae
-      shardy
       khaneliman
     ];
     sourceProvenance = [ lib.sourceTypes.fromSource ];
