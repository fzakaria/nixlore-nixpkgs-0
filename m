From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pshash: 0.1.23.1 -> 0.1.23.2
Date: Wed, 11 Nov 2026 09:30:33 +0000
Message-ID: <586635.patch.2a6f4ef222ad@nixpkgs.nixlore.dev>
In-Reply-To: <586635@nixpkgs.nixlore.dev>
References: <586635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586635/commits/2a6f4ef222ad37153f829d8b6b8372929071a2e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
index 2e561f474e9d..e7cb2b301a5d 100644
--- a/pkgs/by-name/ps/pshash/package.nix
+++ b/pkgs/by-name/ps/pshash/package.nix
@@ -5,12 +5,12 @@
 }:
 haskellPackages.mkDerivation rec {
   pname = "pshash";
-  version = "0.1.23.1";
+  version = "0.1.23.2";
   src = fetchFromGitHub {
     owner = "thornoar";
     repo = "pshash";
     tag = "v${version}";
-    hash = "sha256-4R+aJAmL8G6Nhw9+4wbni1BA0Rq0vVdEAKtH7hG8sjE=";
+    hash = "sha256-YrNNisdkACO0Vnwl4nvZln+4rhUo74YRCXU8lGSAAoA=";
   };
 
   postPatch = ''
