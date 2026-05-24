From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] x265: enable strictDeps
Date: Sun, 24 May 2026 03:32:30 +0000
Message-ID: <523529.patch.5dde0ed87c7d@nixpkgs.nixlore.dev>
In-Reply-To: <523529@nixpkgs.nixlore.dev>
References: <523529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523529/commits/5dde0ed87c7d32b3143300d775d0f840cf07825f
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index e6d5dcc0f7c0..d94727bc8afd 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -74,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     echo 'set(X265_LATEST_TAG "${finalAttrs.version}")' >> ./cmake/Version.cmake
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
   ]
