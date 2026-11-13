From: "Nathan Gill" <n@ngill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hollywood: add maintainer olduser101
Date: Fri, 13 Nov 2026 20:48:53 +0000
Message-ID: <587838.patch.94cac24b93c8@nixpkgs.nixlore.dev>
In-Reply-To: <587838@nixpkgs.nixlore.dev>
References: <587838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587838/commits/94cac24b93c87a65685c207b005a5804b2d8b7b3
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hollywood/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/hollywood/package.nix b/pkgs/by-name/ho/hollywood/package.nix
index c45f76163b3a..89224b37a629 100644
--- a/pkgs/by-name/ho/hollywood/package.nix
+++ b/pkgs/by-name/ho/hollywood/package.nix
@@ -85,6 +85,6 @@ stdenv.mkDerivation {
     mainProgram = "hollywood";
     homepage = "https://a.hollywood.computer/";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ olduser101 ];
   };
 }
