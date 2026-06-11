From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] trivy: 0.69.3 -> 0.71.0
Date: Thu, 11 Jun 2026 15:50:33 +0000
Message-ID: <530772.patch.0df0908ddc28@nixpkgs.nixlore.dev>
In-Reply-To: <530772@nixpkgs.nixlore.dev>
References: <530772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530772/commits/0df0908ddc283f537d6608d43b9694c068ad765a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee6646450ffa2adaa5b8c7c6525c8b7d1c1d0427)
---
 pkgs/by-name/tr/trivy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trivy/package.nix b/pkgs/by-name/tr/trivy/package.nix
index 38423c3c63a6..e5a6a88f7410 100644
--- a/pkgs/by-name/tr/trivy/package.nix
+++ b/pkgs/by-name/tr/trivy/package.nix
@@ -17,19 +17,19 @@ buildGoModule (finalAttrs: {
   # that the signs present then are not present now.
   # Finally, weigh the risk of a compromised release against the expected
   # benefit of the update, and consider the possibility of not updating.
-  version = "0.69.3"; # Did you read the comment?
+  version = "0.71.0"; # Did you read the comment?
 
   src = fetchFromGitHub {
     owner = "aquasecurity";
     repo = "trivy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lzFcLyrORA+1LxS4nzJVvilg29GTNiGRmnjJ47ev/yU=";
+    hash = "sha256-wlvG8iGPBbHV66SOT0zek2VN1QawksVQwM9LSEItzh4=";
   };
 
   # Hash mismatch on across Linux and Darwin
   proxyVendor = true;
 
-  vendorHash = "sha256-aqSB2pakYH713GSbIAHwAL9Gio17MzZtwqfh9sbzDBs=";
+  vendorHash = "sha256-n5eWyKpG47LuXPzMO+/tzhFs4F+grWQAThCoGEMQ2S8=";
 
   subPackages = [ "cmd/trivy" ];
 
