From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amd-libflame: 5.3.2 -> 6.0.0
Date: Wed, 11 Nov 2026 06:38:59 +0000
Message-ID: <586579.patch.43a1977fe98c@nixpkgs.nixlore.dev>
In-Reply-To: <586579@nixpkgs.nixlore.dev>
References: <586579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586579/commits/43a1977fe98c341c97a4569514b81c6a3d4e801c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amd-libflame/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amd-libflame/package.nix b/pkgs/by-name/am/amd-libflame/package.nix
index 2ffa8f1aa26b..70aac87cc805 100644
--- a/pkgs/by-name/am/amd-libflame/package.nix
+++ b/pkgs/by-name/am/amd-libflame/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amd-libflame";
-  version = "5.3.2";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "amd";
     repo = "libflame";
     tag = finalAttrs.version;
-    hash = "sha256-Zl9qw8pb2z7+SKJujHg3/NVt0m2gdmFE6cVXS7wGzAI=";
+    hash = "sha256-Qpyt1ftwLkfdEDGCZ57y9Czkmo8HihO18p/AlbzNRtc=";
   };
 
   postPatch = ''
