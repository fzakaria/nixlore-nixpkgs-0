From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] helmsman: repo owner changed
Date: Sat, 30 Aug 2025 11:16:32 +0000
Message-ID: <438588.patch.fa56da1bbdbc@nixpkgs.nixlore.dev>
In-Reply-To: <438588@nixpkgs.nixlore.dev>
References: <438588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438588/commits/fa56da1bbdbc462c0e4f176065b9fc2390086280
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmsman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helmsman/package.nix b/pkgs/by-name/he/helmsman/package.nix
index 84d6e8435377..74dc6b3897f7 100644
--- a/pkgs/by-name/he/helmsman/package.nix
+++ b/pkgs/by-name/he/helmsman/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "4.0.1";
 
   src = fetchFromGitHub {
-    owner = "Praqma";
+    owner = "mkubaczyk";
     repo = "helmsman";
     rev = "v${finalAttrs.version}";
     sha256 = "sha256-As0YjqMdPCgIzYWB1Wf3R11mwj6CglWZdvCRzlHDvkw=";
