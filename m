From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttt: 1.10.0 -> 1.12.0
Date: Fri, 13 Nov 2026 19:07:38 +0000
Message-ID: <587804.patch.47bba04403bf@nixpkgs.nixlore.dev>
In-Reply-To: <587804@nixpkgs.nixlore.dev>
References: <587804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587804/commits/47bba04403bf6eb20e440f247f7597c3ba27fed3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttt/package.nix b/pkgs/by-name/tt/ttt/package.nix
index 682ea766474e..a1b66c53d5ca 100644
--- a/pkgs/by-name/tt/ttt/package.nix
+++ b/pkgs/by-name/tt/ttt/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "ttt";
-  version = "1.10.0";
+  version = "1.12.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "eugenioenko";
     repo = "ttt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OM7lZgqOiGIyk+bOnOl95Iy8JKte68Q2gJGaeTb4XB0=";
+    hash = "sha256-Ne9FApvOq3RhlcTN7joHzdcNDra/3QJqtg5ZtDWcqL4=";
   };
 
-  vendorHash = "sha256-Rlv/akRDQwbbpGblCaVoWRPQnspg0Ijt7bpm3jYmDeE=";
+  vendorHash = "sha256-Snis8gmPqxuuO9+RJxEasHlUg5GVdV6GgNH4UTkCBvs=";
 
   ldflags = [
     "-s"
