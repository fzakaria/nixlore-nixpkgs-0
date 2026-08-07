From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirrorbits: 0.6.1 -> 0.6.2
Date: Fri, 07 Aug 2026 10:43:22 +0000
Message-ID: <550141.patch.3058da3f7d74@nixpkgs.nixlore.dev>
In-Reply-To: <550141@nixpkgs.nixlore.dev>
References: <550141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550141/commits/3058da3f7d74a2b181a02dbbe56834af43598107
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirrorbits/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mirrorbits/package.nix b/pkgs/by-name/mi/mirrorbits/package.nix
index 392239914eaa..dd39ecad2c37 100644
--- a/pkgs/by-name/mi/mirrorbits/package.nix
+++ b/pkgs/by-name/mi/mirrorbits/package.nix
@@ -10,20 +10,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "mirrorbits";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "videolabs";
     repo = "mirrorbits";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PqPE/PgIyQylbYoABC/saxLF83XjgRAS0QimragJ8P8=";
+    hash = "sha256-oMUBLWwyNtGRMVd8nQrkQsuLdx57jiGdH0L7HrHcr9U=";
   };
 
   postPatch = ''
     rm -rf vendor
   '';
 
-  vendorHash = "sha256-cdD9RvOtgN/SHtgrtrucnUI+nnO/FabUyPRdvgoL44o=";
+  vendorHash = "sha256-AxBGSFbg8KpO3Yq5y3PXY2Yh2Xn+YeyYnp4mXw1iZe8=";
 
   nativeBuildInputs = [ pkg-config ];
 
