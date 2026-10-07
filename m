From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] laszip: fix license
Date: Wed, 07 Oct 2026 09:08:38 +0000
Message-ID: <571226.patch.95d93127e88e@nixpkgs.nixlore.dev>
In-Reply-To: <571226@nixpkgs.nixlore.dev>
References: <571226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571226/commits/95d93127e88e425feaf8b347428573cdeb21e09f
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/la/laszip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/laszip/package.nix b/pkgs/by-name/la/laszip/package.nix
index e0c450fbe9f6..1a0190d53861 100644
--- a/pkgs/by-name/la/laszip/package.nix
+++ b/pkgs/by-name/la/laszip/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Turn quickly bulky LAS files into compact LAZ files without information loss";
     homepage = "https://laszip.org";
     changelog = "https://github.com/LASzip/LASzip/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hythera ];
     platforms = lib.platforms.unix;
   };
