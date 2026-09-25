From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] pachyderm: fix homepage
Date: Fri, 25 Sep 2026 22:34:02 +0000
Message-ID: <566990.patch.9aa3d061effc@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/9aa3d061effc2e5b8796430411fb38695f57a50e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pachyderm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pachyderm/package.nix b/pkgs/by-name/pa/pachyderm/package.nix
index fe7b49b712b8..5bf6eacb7910 100644
--- a/pkgs/by-name/pa/pachyderm/package.nix
+++ b/pkgs/by-name/pa/pachyderm/package.nix
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Containerized Data Analytics";
-    homepage = "https://www.pachyderm.com/";
+    homepage = "https://github.com/pachyderm/pachyderm";
     license = lib.licenses.asl20;
     maintainers = [ ];
     mainProgram = "pachctl";
