From: "Petr Portnov" <mrjarviscraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-bundle: add progrm-jarvis to maintainers
Date: Thu, 27 Nov 2025 15:00:59 +0000
Message-ID: <465636.patch.c5d1279a4d01@nixpkgs.nixlore.dev>
In-Reply-To: <465636@nixpkgs.nixlore.dev>
References: <465636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465636/commits/c5d1279a4d0149326f139b26d9ac7b79e5d4e9a8
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bundle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index 02a620561354..d1f0ff50d118 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -39,6 +39,6 @@ rustPlatform.buildRustPackage {
       asl20
       mit
     ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 }
