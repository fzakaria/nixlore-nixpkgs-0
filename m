From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] todds: Remove weirdrock from maintainers
Date: Fri, 05 Jun 2026 10:12:36 +0000
Message-ID: <528328.patch.231059cd5948@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328/commits/231059cd594841bd3e47435ef25ae51d25e6df69
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Request for removal: https://github.com/NixOS/nixpkgs/pull/528328#pullrequestreview-4527961416.
---
 pkgs/by-name/to/todds/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
index daff83ce6dcb..05d90549f37c 100644
--- a/pkgs/by-name/to/todds/package.nix
+++ b/pkgs/by-name/to/todds/package.nix
@@ -75,7 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/todds-encoder/todds";
     changelog = "https://github.com/todds-encoder/todds/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ weirdrock ];
+    maintainers = with lib.maintainers; [
+      adda
+    ];
     mainProgram = "todds";
     platforms = lib.platforms.linux;
   };
