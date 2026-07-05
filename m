From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/tests/release: stop testing nix_2_28
Date: Sun, 05 Jul 2026 15:16:24 +0000
Message-ID: <538699.patch.eddcb5f22850@nixpkgs.nixlore.dev>
In-Reply-To: <538699@nixpkgs.nixlore.dev>
References: <538699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538699/commits/eddcb5f228506f46a0572f9802b4b1ad8d13f9be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See 7d940ca0826ccc5df254671d38ba41bf7b64f5c2 and #538699.

Not-cherry-picked-because: already done on master
---
 lib/tests/release.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 54d62f87b3d5..280c88cee66b 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -9,7 +9,6 @@
   pkgsBB ? pkgs.pkgsBuildBuild,
   nix ? pkgs-nixVersions.stable,
   nixVersions ? [
-    pkgs-nixVersions.nix_2_28
     nix
     pkgs-nixVersions.latest
   ],
