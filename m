From: "L14m" <liamthexpl0rer@l14mx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] livekit: add maintainer
Date: Sun, 25 Oct 2026 13:42:13 +0000
Message-ID: <578804.patch.f830d6bb136c@nixpkgs.nixlore.dev>
In-Reply-To: <578804@nixpkgs.nixlore.dev>
References: <578804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578804/commits/f830d6bb136cc549d0f05ada68af11914578c43b
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/livekit/package.nix b/pkgs/by-name/li/livekit/package.nix
index 12973940a4ef..af038c68569a 100644
--- a/pkgs/by-name/li/livekit/package.nix
+++ b/pkgs/by-name/li/livekit/package.nix
@@ -30,7 +30,10 @@ buildGoModule (finalAttrs: {
     description = "End-to-end stack for WebRTC. SFU media server and SDKs";
     homepage = "https://livekit.io/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mgdelacroix ];
+    maintainers = with lib.maintainers; [
+      mgdelacroix
+      liamthexpl0rer
+    ];
     mainProgram = "livekit-server";
   };
 })
