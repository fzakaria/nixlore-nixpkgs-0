From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenmask: 0.2.26 -> 0.2.27
Date: Thu, 12 Nov 2026 20:06:37 +0000
Message-ID: <587353.patch.9323122dbead@nixpkgs.nixlore.dev>
In-Reply-To: <587353@nixpkgs.nixlore.dev>
References: <587353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587353/commits/9323122dbead54685dc186a689c54299f890f059
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenmask/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/greenmask/package.nix b/pkgs/by-name/gr/greenmask/package.nix
index c993b5b3e3b4..68952aabaff5 100644
--- a/pkgs/by-name/gr/greenmask/package.nix
+++ b/pkgs/by-name/gr/greenmask/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "greenmask";
-  version = "0.2.26";
+  version = "0.2.27";
 
   src = fetchFromGitHub {
     owner = "GreenmaskIO";
     repo = "greenmask";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ChQHMhhlpGLkRlgYR+H19wpj0NC8eEshTVs5vv1wQhI=";
+    hash = "sha256-QIHF8jgjHoLeIBPvt4kp3RQZnsrpQ3LsAND6QCn/JfQ=";
   };
 
-  vendorHash = "sha256-OelcviMjEEJAIYzCgGFj6uJB+GTnkf1rxqjtz8ppHjs=";
+  vendorHash = "sha256-4vmN0VdLvwTB8/pb36b4kC+zjpVvNiHvPNL+ux6E8mI=";
 
   subPackages = [ "cmd/greenmask/" ];
 
