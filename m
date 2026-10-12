From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbirds: 1.6.0 -> 1.7.0
Date: Mon, 12 Oct 2026 06:45:39 +0000
Message-ID: <573080.patch.50a70ef3cf58@nixpkgs.nixlore.dev>
In-Reply-To: <573080@nixpkgs.nixlore.dev>
References: <573080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573080/commits/50a70ef3cf58a874b4c9573880bdd47eec6122a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbirds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cb/cbirds/package.nix b/pkgs/by-name/cb/cbirds/package.nix
index 08aadf84aa77..974bc93be4f8 100644
--- a/pkgs/by-name/cb/cbirds/package.nix
+++ b/pkgs/by-name/cb/cbirds/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cbirds";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "clainstone";
     repo = "cbirds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MMctTFtEUYt3xn7gFYWcMlRFLkFXW+wu6/hTtTkO6Og=";
+    hash = "sha256-c6EDQe+hyhhENRU1OGQbCg/uLCdDmaZFfNs5AxuOpUc=";
   };
 
   strictDeps = true;
