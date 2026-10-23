From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nab: fix meta.changelog
Date: Fri, 23 Oct 2026 02:05:33 +0000
Message-ID: <577622.patch.4ae2b1227dbb@nixpkgs.nixlore.dev>
In-Reply-To: <577622@nixpkgs.nixlore.dev>
References: <577622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577622/commits/4ae2b1227dbb5d8f2b69d6602c304f0b8edb9b17
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nab/default.nix b/pkgs/development/python-modules/nab/default.nix
index 3342a0b589d3..54ea9e23faee 100644
--- a/pkgs/development/python-modules/nab/default.nix
+++ b/pkgs/development/python-modules/nab/default.nix
@@ -74,7 +74,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "PubGrub-based dependency resolver for Python packages";
     homepage = "https://github.com/notatallshaw/nab";
-    changelog = "https://github.com/notatallshaw/nab/releases/tag/v${finalAttrs.src.tag}";
+    changelog = "https://github.com/notatallshaw/nab/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mdaniels5757 ];
     mainProgram = "nab";
