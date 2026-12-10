From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] zeroclaw: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:51 +0000
Message-ID: <600188.patch.b06f68069b60@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/b06f68069b600259da23f78f90fd9cd1e2be31c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2de82dc00a4eb026345912d9c9091a6c529c13bf)
---
 pkgs/by-name/ze/zeroclaw/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index 153f31ad7bc3..7472307d374c 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -130,10 +130,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/zeroclaw-labs/zeroclaw";
     changelog = "https://github.com/zeroclaw-labs/zeroclaw/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      drupol
-      nixosclaw
-    ];
+    maintainers = with lib.maintainers; [ nixosclaw ];
     mainProgram = "zeroclaw";
   };
 })
