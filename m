From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reticulum-go: update license
Date: Tue, 10 Nov 2026 23:29:03 +0000
Message-ID: <586464.patch.53ae9bfa34cc@nixpkgs.nixlore.dev>
In-Reply-To: <586464@nixpkgs.nixlore.dev>
References: <586464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586464/commits/53ae9bfa34ccfe7c5416cd0baf392ae598ec54f6
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project is licensed under the Reticulum license since v1.3.0.

See: https://github.com/Quad4-Software/Reticulum-Go/commit/5e17f7d2d8
---
 pkgs/by-name/re/reticulum-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reticulum-go/package.nix b/pkgs/by-name/re/reticulum-go/package.nix
index 52c07094ef2c..a65d77d72048 100644
--- a/pkgs/by-name/re/reticulum-go/package.nix
+++ b/pkgs/by-name/re/reticulum-go/package.nix
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/Quad4-Software/Reticulum-Go/releases/tag/${finalAttrs.src.tag}";
     description = "High-performance Go implementation of the Reticulum Network Stack";
     homepage = "https://github.com/Quad4-Software/Reticulum-Go";
-    license = lib.licenses.asl20;
+    license = lib.licenses.reticulum;
     mainProgram = "reticulum-go";
     maintainers = with lib.maintainers; [ drupol ];
   };
