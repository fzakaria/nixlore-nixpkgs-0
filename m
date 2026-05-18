From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hddfancontrol: add meta.platforms
Date: Mon, 18 May 2026 17:58:55 +0000
Message-ID: <521657.patch.f476a496f80d@nixpkgs.nixlore.dev>
In-Reply-To: <521657@nixpkgs.nixlore.dev>
References: <521657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521657/commits/f476a496f80df9cec83fcca9cde500f09f8eb792
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has no chance of working on non-linux systems
---
 pkgs/by-name/hd/hddfancontrol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hd/hddfancontrol/package.nix b/pkgs/by-name/hd/hddfancontrol/package.nix
index 3912c9d953fc..089dd611b092 100644
--- a/pkgs/by-name/hd/hddfancontrol/package.nix
+++ b/pkgs/by-name/hd/hddfancontrol/package.nix
@@ -69,5 +69,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       philipwilk
     ];
     mainProgram = "hddfancontrol";
+    platforms = lib.platforms.linux;
   };
 })
