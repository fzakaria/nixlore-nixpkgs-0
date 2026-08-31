From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] http3-ytproxy: add fijxu as maintainer
Date: Mon, 31 Aug 2026 19:52:48 +0000
Message-ID: <558518.patch.b79b3848237b@nixpkgs.nixlore.dev>
In-Reply-To: <558518@nixpkgs.nixlore.dev>
References: <558518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558518/commits/b79b3848237b78f13e392f0e77e705d7d15f2d9d
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/http3-ytproxy/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/http3-ytproxy/package.nix b/pkgs/by-name/ht/http3-ytproxy/package.nix
index fe2f01c0f65c..01627d8dd727 100644
--- a/pkgs/by-name/ht/http3-ytproxy/package.nix
+++ b/pkgs/by-name/ht/http3-ytproxy/package.nix
@@ -34,7 +34,10 @@ buildGoModule {
     description = "YouTube traffic proxy for video playback and images";
     homepage = "https://github.com/TeamPiped/http3-ytproxy";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ _999eagle ];
+    maintainers = with lib.maintainers; [
+      _999eagle
+      Fijxu
+    ];
     mainProgram = "http3-ytproxy";
   };
 }
