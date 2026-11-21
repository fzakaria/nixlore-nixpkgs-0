From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgfmt: 2.3.2 -> 2.3.5
Date: Sat, 21 Nov 2026 00:16:02 +0000
Message-ID: <591089.patch.b3d61257ecee@nixpkgs.nixlore.dev>
In-Reply-To: <591089@nixpkgs.nixlore.dev>
References: <591089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591089/commits/b3d61257ecee7ca6173b1e85e3db459b70e13260
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgfmt/package.nix b/pkgs/by-name/pg/pgfmt/package.nix
index ed474f138eb9..6bf1120153eb 100644
--- a/pkgs/by-name/pg/pgfmt/package.nix
+++ b/pkgs/by-name/pg/pgfmt/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "pgfmt";
-  version = "2.3.2";
+  version = "2.3.5";
 
   src = fetchFromGitHub {
     owner = "gmr";
     repo = "pgfmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DHSgmuqocrJoLsK1dU2jt2M4DiTupxAM42GvDx0VyI8=";
+    hash = "sha256-w2XbL1lIj2sMFTQYusjHF9i9h0PId9pImkFURtGXRVc=";
   };
 
-  cargoHash = "sha256-crpVd2xKBtKnFJhdzB3+t1qVXGDVjrf6adGZeAOQzPg=";
+  cargoHash = "sha256-I8cMSGUq0DIRs1uedK6zlbGAXCqQaO/yM2TAQ171bUU=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
