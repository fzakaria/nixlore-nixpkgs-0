From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] skewrun: adjust licenses
Date: Sat, 25 Jul 2026 21:40:54 +0000
Message-ID: <545770.patch.34ad1b15a009@nixpkgs.nixlore.dev>
In-Reply-To: <545770@nixpkgs.nixlore.dev>
References: <545770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545770/commits/34ad1b15a009f47986ac3004a18c9918a7a7a089
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skewrun/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/skewrun/package.nix b/pkgs/by-name/sk/skewrun/package.nix
index 237e9ff56fc2..0958ce8e4485 100644
--- a/pkgs/by-name/sk/skewrun/package.nix
+++ b/pkgs/by-name/sk/skewrun/package.nix
@@ -41,7 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Active Directory time discovery toolkit";
     homepage = "https://github.com/JVBotelho/skewrun";
     changelog = "https://github.com/JVBotelho/skewrun/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "skewrun";
   };
