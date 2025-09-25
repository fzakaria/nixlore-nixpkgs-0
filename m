From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] git-recent: replace `buildPhase` with `dontBuild`
Date: Thu, 25 Sep 2025 19:41:20 +0000
Message-ID: <446131.patch.88e82b7cda7b@nixpkgs.nixlore.dev>
In-Reply-To: <446131@nixpkgs.nixlore.dev>
References: <446131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446131/commits/88e82b7cda7b58ca493b374b1d9e5935d9caae72
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-recent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-recent/default.nix b/pkgs/applications/version-management/git-recent/default.nix
index d5f8abea15e9..48f6a97b1043 100644
--- a/pkgs/applications/version-management/git-recent/default.nix
+++ b/pkgs/applications/version-management/git-recent/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  buildPhase = null;
+  dontBuild = true;
 
   installPhase = ''
     mkdir -p $out/bin
