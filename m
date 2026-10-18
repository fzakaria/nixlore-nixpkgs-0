From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plantuml-server: 1.2026.8 -> 1.2026.9
Date: Sun, 18 Oct 2026 19:26:00 +0000
Message-ID: <575721.patch.1166a36c300f@nixpkgs.nixlore.dev>
In-Reply-To: <575721@nixpkgs.nixlore.dev>
References: <575721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575721/commits/1166a36c300fb7a8183d715af4348655ffa2fb8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plantuml-server/package.nix b/pkgs/by-name/pl/plantuml-server/package.nix
index 816238993e42..919605c4125c 100644
--- a/pkgs/by-name/pl/plantuml-server/package.nix
+++ b/pkgs/by-name/pl/plantuml-server/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "plantuml-server";
-  version = "1.2026.8";
+  version = "1.2026.9";
 
   src = fetchurl {
     url = "https://github.com/plantuml/plantuml-server/releases/download/v${finalAttrs.version}/plantuml-v${finalAttrs.version}.war";
-    hash = "sha256-QfFnGVFKyRtxfkcXc0TcSUWnbvsqhUkmalJeKHOra/Q=";
+    hash = "sha256-YcLrJd83Ub5Ud0fc+4SuKwlu24rOrts7sWbv/h1LkuI=";
   };
 
   dontUnpack = true;
