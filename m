From: "Julius Zeidler" <jz@chaos.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pangolin-cli: 0.16.0 -> 0.17.0
Date: Thu, 17 Sep 2026 18:22:27 +0000
Message-ID: <564306.patch.87047d96887c@nixpkgs.nixlore.dev>
In-Reply-To: <564306@nixpkgs.nixlore.dev>
References: <564306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564306/commits/87047d96887ce2d731c3476f629a736e597e71bc
X-GitHub-Login: zeidlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangolin-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
index c27cdb3be96b..a5e42399de7c 100644
--- a/pkgs/by-name/pa/pangolin-cli/package.nix
+++ b/pkgs/by-name/pa/pangolin-cli/package.nix
@@ -10,20 +10,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "pangolin-cli";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-lde0hkXJVZnv8rQrqy/FNNw96iMjMvzwAdZHl/vruMA=";
+    hash = "sha256-zmPe+dxbwdKAY+6xTQV7CwIifRMOjKSFwJU8IjytgXQ=";
   };
 
   ldflags = [
     "-X github.com/fosrl/cli/internal/version.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-Qp0fSkbjxGTo2FHq31oCH2JD13aCZdMwf/rS4lDygio=";
+  vendorHash = "sha256-BAI5T7W0Wixcn11sr41cIMYlfsnjNAcuzYnDLWI1pcs=";
 
   nativeBuildInputs = [ installShellFiles ];
 
