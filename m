From: "Charlie Graven" <charlie@graven.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ab-av1: add chgrv to maintainers
Date: Mon, 17 Aug 2026 09:24:07 +0000
Message-ID: <553581.patch.7e96e7ddab6b@nixpkgs.nixlore.dev>
In-Reply-To: <553581@nixpkgs.nixlore.dev>
References: <553581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553581/commits/7e96e7ddab6b99ecad970373d73e23cf6218a596
X-GitHub-Login: chgrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/ab-av1/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ab/ab-av1/package.nix b/pkgs/by-name/ab/ab-av1/package.nix
index 1920f5327c8f..b9bb37c24765 100644
--- a/pkgs/by-name/ab/ab-av1/package.nix
+++ b/pkgs/by-name/ab/ab-av1/package.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/alexheretic/ab-av1";
     changelog = "https://github.com/alexheretic/ab-av1/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ chgrv ];
     mainProgram = "ab-av1";
   };
 })
