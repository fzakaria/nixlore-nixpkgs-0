From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] revanity-go: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:38 +0000
Message-ID: <600188.patch.42f95288a720@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/42f95288a720f9c7e03f23c65fbeb4296514288c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d8b2855cb0698174c3a98ea4eb0f343c2690721)
---
 pkgs/by-name/re/revanity-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/revanity-go/package.nix b/pkgs/by-name/re/revanity-go/package.nix
index 97b0a99ac505..7276e737d6ad 100644
--- a/pkgs/by-name/re/revanity-go/package.nix
+++ b/pkgs/by-name/re/revanity-go/package.nix
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
     description = "Go implementation of Revanity, a Reticulum/LXMF vanity address generator";
     homepage = "https://github.com/ratspeak/revanity-go";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "revanity-go";
   };
 })
