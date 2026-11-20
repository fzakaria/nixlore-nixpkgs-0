From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mautrix-whatsapp: add logn to maintainers
Date: Fri, 20 Nov 2026 16:24:44 +0000
Message-ID: <590901.patch.9983410073b0@nixpkgs.nixlore.dev>
In-Reply-To: <590901@nixpkgs.nixlore.dev>
References: <590901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590901/commits/9983410073b021bfc8f4100fe7dd3f73c2eedf91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 382c11f9e7c4101a03ee91aaace65074c4e5d101)
---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index c2eaa5abc21e..0e8df165bfc7 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -55,6 +55,7 @@ buildGoModule (finalAttrs: {
       ma27
       chvp
       SchweGELBin
+      logn
     ];
     mainProgram = "mautrix-whatsapp";
   };
