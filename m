From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddhx: add meta.mainProgram
Date: Thu, 04 Jun 2026 02:35:23 +0000
Message-ID: <527823.patch.9a2ae538fd42@nixpkgs.nixlore.dev>
In-Reply-To: <527823@nixpkgs.nixlore.dev>
References: <527823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527823/commits/9a2ae538fd4202f087a75ce0df0c04bd8ed42c51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a0d58a094f48fda68506d4b5c91028833b58138)
---
 pkgs/by-name/dd/ddhx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dd/ddhx/package.nix b/pkgs/by-name/dd/ddhx/package.nix
index 60b1bac8e0fb..e69826b472ed 100644
--- a/pkgs/by-name/dd/ddhx/package.nix
+++ b/pkgs/by-name/dd/ddhx/package.nix
@@ -31,5 +31,6 @@ buildDubPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.ryand56 ];
     platforms = lib.platforms.unix;
+    mainProgram = "ddhx";
   };
 })
