From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvibrant: 1.1.0 -> 1.2.0
Date: Sat, 07 Mar 2026 01:53:15 +0000
Message-ID: <497420.patch.f2798dda2506@nixpkgs.nixlore.dev>
In-Reply-To: <497420@nixpkgs.nixlore.dev>
References: <497420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497420/commits/f2798dda25066a4b11bc9ce9ce7ddb1aeb311578
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvibrant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
index afabbff94736..44ce191f6bb0 100644
--- a/pkgs/by-name/nv/nvibrant/package.nix
+++ b/pkgs/by-name/nv/nvibrant/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nvibrant";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "Tremeschin";
     repo = "nvibrant";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RZIi1V3hcwZdaI84Nd0YSQOjDng9/ZDg7aqfTL7GJIU=";
+    hash = "sha256-o3IS8F8uKFfr0KnzkxvctBzJDP3Qpwu58LkXXGd5X8c=";
     fetchSubmodules = true;
   };
 
