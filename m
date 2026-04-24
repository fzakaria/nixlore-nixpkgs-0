From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rsonpath: add progrm_jarvis to maintainers
Date: Fri, 24 Apr 2026 20:26:54 +0000
Message-ID: <513170.patch.54922caa0149@nixpkgs.nixlore.dev>
In-Reply-To: <513170@nixpkgs.nixlore.dev>
References: <513170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513170/commits/54922caa0149930853deb600b76758116aee0781
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsonpath/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rsonpath/package.nix b/pkgs/by-name/rs/rsonpath/package.nix
index ba8ec459c122..d31cdce6190b 100644
--- a/pkgs/by-name/rs/rsonpath/package.nix
+++ b/pkgs/by-name/rs/rsonpath/package.nix
@@ -25,7 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/v0ldek/rsonpath";
     changelog = "https://github.com/v0ldek/rsonpath/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tbutter ];
+    maintainers = with lib.maintainers; [
+      tbutter
+      progrm_jarvis
+    ];
     mainProgram = "rq";
   };
 })
