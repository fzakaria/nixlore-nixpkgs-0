From: =?utf-8?q?Leon_Schwarz=C3=A4ugl?= <leon.schwarzaeugl@imba.oeaw.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] oauth2-proxy: add swarsel as maintainer
Date: Sun, 08 Feb 2026 13:22:18 +0000
Message-ID: <488331.patch.45c6dbeba89c@nixpkgs.nixlore.dev>
In-Reply-To: <488331@nixpkgs.nixlore.dev>
References: <488331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488331/commits/45c6dbeba89cb3150f9bdad9b9f933d14b1c9fc2
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oauth2-proxy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index 98764ad79e0c..5abf7c742089 100644
--- a/pkgs/by-name/oa/oauth2-proxy/package.nix
+++ b/pkgs/by-name/oa/oauth2-proxy/package.nix
@@ -29,5 +29,8 @@ buildGoModule rec {
     homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
     license = lib.licenses.mit;
     mainProgram = "oauth2-proxy";
+    maintainers = with lib.maintainers; [
+      swarsel
+    ];
   };
 }
