From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvlc: 3.0.22 -> 3.0.23
Date: Wed, 17 Dec 2025 17:37:16 +0000
Message-ID: <471725.patch.28b522d3584a@nixpkgs.nixlore.dev>
In-Reply-To: <471725@nixpkgs.nixlore.dev>
References: <471725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471725/commits/28b522d3584ab415fcd4890b879979fc3796b3e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index d95ae06be8f2..2e84be4af0fb 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -103,14 +103,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "${optionalString onlyLibVLC "lib"}vlc";
-  version = "3.0.22";
+  version = "3.0.23";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "vlc";
     rev = finalAttrs.version;
-    hash = "sha256-EI8w8Nep8Vhgp+5wKOdtbFHiSkURnGqb/AjTfELTq1w=";
+    hash = "sha256-v9X0oiGAJF4/4jv29dBv2AX8kpO4mhYwZTwkeGCMt0E=";
   };
 
   depsBuildBuild = optionals waylandSupport [ pkg-config ];
