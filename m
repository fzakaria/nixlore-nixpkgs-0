From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] documenso: use npmDepsFetcherVersion = 2
Date: Thu, 26 Feb 2026 19:01:53 +0000
Message-ID: <494454.patch.779d88c78e07@nixpkgs.nixlore.dev>
In-Reply-To: <494454@nixpkgs.nixlore.dev>
References: <494454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494454/commits/779d88c78e07355db24cee6367d4b9230bf7dffc
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/documenso/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/documenso/package.nix b/pkgs/by-name/do/documenso/package.nix
index 418d325eddb8..aa046e28eacc 100644
--- a/pkgs/by-name/do/documenso/package.nix
+++ b/pkgs/by-name/do/documenso/package.nix
@@ -34,7 +34,8 @@ buildNpmPackage (finalAttrs: {
     ./turbo.json.patch
   ];
 
-  npmDepsHash = "sha256-ZddRSBDasa3mMAS2dqXgXRMOc1nvspdXsuTZ7c+einw=";
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-Up/P1ZHW+Drlig8lXKVH1/TFNF48fi46yCboOxfMzsk=";
 
   nativeBuildInputs = [
     pkg-config
