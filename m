From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distro-info-data: 0.69 -> 0.70
Date: Sat, 24 Oct 2026 01:47:05 +0000
Message-ID: <578129.patch.1dc29fd0140e@nixpkgs.nixlore.dev>
In-Reply-To: <578129@nixpkgs.nixlore.dev>
References: <578129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578129/commits/1dc29fd0140e495ea64d05d81c52dd5ad21699de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8e6a231c21157cae177df6045cd23bfc32f29b6)
---
 pkgs/by-name/di/distro-info-data/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/distro-info-data/package.nix b/pkgs/by-name/di/distro-info-data/package.nix
index 2b3ca75e3452..b35275fab16e 100644
--- a/pkgs/by-name/di/distro-info-data/package.nix
+++ b/pkgs/by-name/di/distro-info-data/package.nix
@@ -6,14 +6,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "distro-info-data";
-  version = "0.69";
+  version = "0.70";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "distro-info-data";
     tag = "debian/${finalAttrs.version}";
-    hash = "sha256-EsIg+ZPTKVXHvvGnwFSgzFfn+h0JTXcYzCP4ewFM5Kc=";
+    hash = "sha256-aTQak1meAqj/bTcw0Ky9xtYAuDISZ14EuOxwKsJZMhw=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
