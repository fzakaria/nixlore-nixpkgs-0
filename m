From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotenberg: update description
Date: Fri, 20 Mar 2026 17:28:11 +0000
Message-ID: <501683.patch.43dbccf5abb2@nixpkgs.nixlore.dev>
In-Reply-To: <501683@nixpkgs.nixlore.dev>
References: <501683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501683/commits/43dbccf5abb2443cefa75c5cd54296fe53a2abcb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotenberg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index 6e402baf96fc..ec7a75d7ccd9 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -109,7 +109,7 @@ buildGo126Module (finalAttrs: {
   };
 
   meta = {
-    description = "Converts numerous document formats into PDF files";
+    description = "A developer-friendly API for converting many document formats into PDF files, and more!";
     mainProgram = "gotenberg";
     homepage = "https://gotenberg.dev";
     changelog = "https://github.com/gotenberg/gotenberg/releases/tag/v${finalAttrs.version}";
