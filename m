From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openbsd: add iamanaws as maintainer
Date: Thu, 26 Nov 2026 05:24:42 +0000
Message-ID: <593447.patch.906db19fcb99@nixpkgs.nixlore.dev>
In-Reply-To: <593447@nixpkgs.nixlore.dev>
References: <593447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593447/commits/906db19fcb990e853f9abfb64dcbab40ecc99293
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1853a70d804859c15a6b9d1fe2f4e03070f01cfd)
---
 pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
index a6f4ab3f41b7..761200da5539 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
@@ -91,7 +91,10 @@ lib.makeOverridable (
       strictDeps = true;
 
       meta = {
-        maintainers = with lib.maintainers; [ ericson2314 ];
+        maintainers = with lib.maintainers; [
+          ericson2314
+          iamanaws
+        ];
         platforms = lib.platforms.openbsd;
         license = lib.licenses.bsd2;
       }
