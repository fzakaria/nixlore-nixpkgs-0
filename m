From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mueval: set pname and version
Date: Wed, 18 Feb 2026 09:40:43 +0000
Message-ID: <491702.patch.5637050a3d35@nixpkgs.nixlore.dev>
In-Reply-To: <491702@nixpkgs.nixlore.dev>
References: <491702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491702/commits/5637050a3d35a862e334e127f38800c694c0b765
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mueval/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mueval/package.nix b/pkgs/by-name/mu/mueval/package.nix
index db216d9958a6..66bcfb1b9c46 100644
--- a/pkgs/by-name/mu/mueval/package.nix
+++ b/pkgs/by-name/mu/mueval/package.nix
@@ -17,7 +17,8 @@ let
 
 in
 stdenv.mkDerivation {
-  name = "mueval-env";
+  pname = "mueval";
+  inherit (haskellPackages.mueval) version;
 
   inherit (haskellPackages) mueval;
 
