From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <opensource@vlaci.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-agecrypt: add vlaci to maintainers
Date: Sun, 18 Oct 2026 19:19:10 +0000
Message-ID: <575717.patch.a5d34e6b894a@nixpkgs.nixlore.dev>
In-Reply-To: <575717@nixpkgs.nixlore.dev>
References: <575717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575717/commits/a5d34e6b894af59092f2fa11933d27715def2af4
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-agecrypt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-agecrypt/package.nix b/pkgs/by-name/gi/git-agecrypt/package.nix
index 5167e8278503..fe619eddbf62 100644
--- a/pkgs/by-name/gi/git-agecrypt/package.nix
+++ b/pkgs/by-name/gi/git-agecrypt/package.nix
@@ -41,7 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/vlaci/git-agecrypt";
     changelog = "https://github.com/vlaci/git-agecrypt/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ kuznetsss ];
+    maintainers = with lib.maintainers; [
+      kuznetsss
+      vlaci
+    ];
     mainProgram = "git-agecrypt";
   };
 })
