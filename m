From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opengothic: add iedame to maintainers
Date: Tue, 01 Dec 2026 20:26:58 +0000
Message-ID: <596247.patch.fec0f0c8d301@nixpkgs.nixlore.dev>
In-Reply-To: <596247@nixpkgs.nixlore.dev>
References: <596247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596247/commits/fec0f0c8d3012e5be1c4f057ea2baabc1fde447e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opengothic/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index e4799c1ddcc1..9a6c369b7f90 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -123,7 +123,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source re-implementation of Gothic 2: Night of the Raven";
     homepage = "https://github.com/Try/OpenGothic";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.azahi ];
+    maintainers = with lib.maintainers; [
+      azahi
+      iedame
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "Gothic2Notr";
   };
