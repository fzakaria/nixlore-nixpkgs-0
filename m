From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mage: enable structuredAttrs
Date: Wed, 04 Nov 2026 16:29:54 +0000
Message-ID: <583224.patch.1208acfe28da@nixpkgs.nixlore.dev>
In-Reply-To: <583224@nixpkgs.nixlore.dev>
References: <583224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583224/commits/1208acfe28da7daee990f40b415d2d8bd228c850
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mage/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mage/package.nix b/pkgs/by-name/ma/mage/package.nix
index 11a406e19142..8c055bdb752e 100644
--- a/pkgs/by-name/ma/mage/package.nix
+++ b/pkgs/by-name/ma/mage/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "mage";
   version = "1.17.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "magefile";
     repo = "mage";
