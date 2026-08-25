From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-signoff: 0.2.1 -> 0.4.1
Date: Tue, 25 Aug 2026 14:34:19 +0000
Message-ID: <556424.patch.defc098ea59d@nixpkgs.nixlore.dev>
In-Reply-To: <556424@nixpkgs.nixlore.dev>
References: <556424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556424/commits/defc098ea59d91b8e1965134ccb4d348aaabe9b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-signoff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/gh-signoff/package.nix b/pkgs/by-name/gh/gh-signoff/package.nix
index 51dbcb45377a..ccbde3dc5f43 100644
--- a/pkgs/by-name/gh/gh-signoff/package.nix
+++ b/pkgs/by-name/gh/gh-signoff/package.nix
@@ -14,7 +14,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gh-signoff";
-  version = "0.2.1"; # version is in the script
+  version = "0.4.1"; # version is in the script
 
   src = fetchFromGitHub {
     owner = "basecamp";
