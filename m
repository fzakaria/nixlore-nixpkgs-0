From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysstat: 12.7.7 -> 12.8.0
Date: Sat, 05 Sep 2026 00:24:29 +0000
Message-ID: <560055.patch.dcccc9fc3c35@nixpkgs.nixlore.dev>
In-Reply-To: <560055@nixpkgs.nixlore.dev>
References: <560055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560055/commits/dcccc9fc3c351e1bc04f6dc75bdcd775ccc12eaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/sysstat/package.nix b/pkgs/by-name/sy/sysstat/package.nix
index 12388a29bb87..55c2ce695183 100644
--- a/pkgs/by-name/sy/sysstat/package.nix
+++ b/pkgs/by-name/sy/sysstat/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sysstat";
-  version = "12.7.7";
+  version = "12.8.0";
 
   src = fetchFromGitHub {
     owner = "sysstat";
     repo = "sysstat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A0ja5/AtRNaXRXCXG2sJsvWrHPePgIIy/+rF+F7RvqI=";
+    hash = "sha256-iBGxggoA6x0VYWgF0QiPnmyjyTSetA1BZwFRBU55s4I=";
   };
 
   buildInputs = [ gettext ];
