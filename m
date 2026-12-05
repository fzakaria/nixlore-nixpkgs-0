From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenmask: 0.2.27 -> 0.3.0
Date: Sat, 05 Dec 2026 14:36:13 +0000
Message-ID: <597951.patch.3f5372d184eb@nixpkgs.nixlore.dev>
In-Reply-To: <597951@nixpkgs.nixlore.dev>
References: <597951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597951/commits/3f5372d184eb60cf45eb87f470f58d929bec0d2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenmask/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/greenmask/package.nix b/pkgs/by-name/gr/greenmask/package.nix
index 68952aabaff5..9999dc85aa61 100644
--- a/pkgs/by-name/gr/greenmask/package.nix
+++ b/pkgs/by-name/gr/greenmask/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "greenmask";
-  version = "0.2.27";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "GreenmaskIO";
     repo = "greenmask";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QIHF8jgjHoLeIBPvt4kp3RQZnsrpQ3LsAND6QCn/JfQ=";
+    hash = "sha256-9ZJnwzgOliS/nRAMHoyzkD0ub/yyVsLYVPlpyvjPCpk=";
   };
 
-  vendorHash = "sha256-4vmN0VdLvwTB8/pb36b4kC+zjpVvNiHvPNL+ux6E8mI=";
+  vendorHash = "sha256-Ypf5xqLGcIK2AyRFIywGXGnc0CZd2DkDdVa854+yS0Y=";
 
   subPackages = [ "cmd/greenmask/" ];
 
