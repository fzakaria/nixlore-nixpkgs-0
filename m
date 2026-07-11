From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlib: 0.8.0 -> 0.8.2
Date: Sat, 11 Jul 2026 02:08:30 +0000
Message-ID: <540585.patch.25e163457f28@nixpkgs.nixlore.dev>
In-Reply-To: <540585@nixpkgs.nixlore.dev>
References: <540585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540585/commits/25e163457f28b4a7b2e149de44c17ec1f618e610
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ml/mlib/package.nix b/pkgs/by-name/ml/mlib/package.nix
index 8f1240d42ef0..5557ec7557a9 100644
--- a/pkgs/by-name/ml/mlib/package.nix
+++ b/pkgs/by-name/ml/mlib/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mlib";
-  version = "0.8.0";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "P-p-H-d";
     repo = "mlib";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-l91UGIxCd6868F21jHTEQd6CgKtuUigxgZJTTnuVPwo=";
+    hash = "sha256-kJYQL1rTcnuFtcqREhi+PCeitV4s+TLGSPciUZDuny0=";
   };
 
   makeFlags = [
