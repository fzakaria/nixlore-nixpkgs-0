From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] sigal: fix homepage
Date: Sat, 26 Sep 2026 10:20:37 +0000
Message-ID: <567133.patch.8bd5de3c9d16@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/8bd5de3c9d16081121e953f778b580809af248af
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sigal/package.nix b/pkgs/by-name/si/sigal/package.nix
index bbff6c991b0e..e47435629112 100644
--- a/pkgs/by-name/si/sigal/package.nix
+++ b/pkgs/by-name/si/sigal/package.nix
@@ -54,7 +54,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Yet another simple static gallery generator";
     mainProgram = "sigal";
-    homepage = "http://sigal.saimon.org/";
+    homepage = "https://sigal.readthedocs.io";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       matthiasbeyer
