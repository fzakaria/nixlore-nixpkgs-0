From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kine: 0.16.3 -> 0.17.9
Date: Fri, 14 Aug 2026 22:08:25 +0000
Message-ID: <552808.patch.dcecede47cc7@nixpkgs.nixlore.dev>
In-Reply-To: <552808@nixpkgs.nixlore.dev>
References: <552808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552808/commits/dcecede47cc7d002c7fc6a4b3d5d356f3c1df758
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kine/package.nix b/pkgs/by-name/ki/kine/package.nix
index 91ece6e4756b..b7e1fe786c9e 100644
--- a/pkgs/by-name/ki/kine/package.nix
+++ b/pkgs/by-name/ki/kine/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kine";
-  version = "0.16.3";
+  version = "0.17.9";
 
   src = fetchFromGitHub {
     owner = "k3s-io";
     repo = "kine";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6/aaG8SE8spR0vNCHSkIRTQf5HoBnRFKjkO01uJHorc=";
+    hash = "sha256-D17bxfaB5Xh/oUXt8KfgKMOvCYNUNhe5W62wC/xOcfU=";
   };
 
-  vendorHash = "sha256-8AWGYrnawnPnAqGr8pDzh6ePzyuY5Q5fy4cdphYELB8=";
+  vendorHash = "sha256-Q7mbEihQ2vS3FdAtY+a7HRKcRkJTZApIaEvE4mzMdPY=";
 
   ldflags = [
     "-s"
