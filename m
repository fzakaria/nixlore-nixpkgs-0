From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] tcprelay: 0.1.1 -> 0.1.3
Date: Wed, 06 May 2026 19:36:46 +0000
Message-ID: <517418.patch.5ffdfbcba4b1@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/5ffdfbcba4b1bfc899c6c89e5404d687c248b546
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcprelay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcprelay/package.nix b/pkgs/by-name/tc/tcprelay/package.nix
index 057ea6afa290..c7d49d289f84 100644
--- a/pkgs/by-name/tc/tcprelay/package.nix
+++ b/pkgs/by-name/tc/tcprelay/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tcprelay";
-  version = "0.1.1";
+  version = "0.1.3";
 
   src = fetchFromGitLab {
     owner = "overhead";
     repo = "tcp-relay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EL189n/amPoW+8IFkyvLQJk+mTslGTOc6TNJJFRTgoo=";
+    hash = "sha256-57Ca5GrXUXF8PFTPChzoxRL/JsfawsZem5mJtude17w=";
   };
 
   vendorHash = null;
