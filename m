From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/53] nodezator: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:48 +0000
Message-ID: <514908.patch.6b81716b9880@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/6b81716b98808a323932819233aeb6c05b85eba6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodezator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nodezator/package.nix b/pkgs/by-name/no/nodezator/package.nix
index c105468a7bda..c92e472d007c 100644
--- a/pkgs/by-name/no/nodezator/package.nix
+++ b/pkgs/by-name/no/nodezator/package.nix
@@ -28,8 +28,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Generalist Python node editor";
     homepage = "https://nodezator.com";
-    downloadPage = "https://github.com/IndiePython/nodezator";
-    changelog = "https://github.com/IndiePython/nodezator/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/IndieSmiths/nodezator";
+    changelog = "https://github.com/IndieSmiths/nodezator/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ theobori ];
     mainProgram = "nodezator";
