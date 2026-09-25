From: "Baptiste Girardeau" <contact@bgirardeau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] agent-browser: add baptiste0928 to maintainers
Date: Fri, 25 Sep 2026 13:16:24 +0000
Message-ID: <566845.patch.7e834a94843a@nixpkgs.nixlore.dev>
In-Reply-To: <566845@nixpkgs.nixlore.dev>
References: <566845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566845/commits/7e834a94843aecb2bd247a9e2e9af69828ce362d
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-browser/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index 61511f9f835f..82dec7252043 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -131,7 +131,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ codgician ];
+    maintainers = with lib.maintainers; [
+      baptiste0928
+      codgician
+    ];
     mainProgram = "agent-browser";
   };
 })
