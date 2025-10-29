From: "razahussain81238" <raza.hussain.81238@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Update pkgs/by-name/jj/jj-fzf/package.nix
Date: Wed, 29 Oct 2025 08:08:22 +0000
Message-ID: <456681.patch.154f0e7de753@nixpkgs.nixlore.dev>
In-Reply-To: <456681@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681/commits/154f0e7de7531d23e83f5dc9c93246d4e91fc593
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/jj/jj-fzf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index 8198438db036..d047b0a982b7 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "tim-janik";
     repo = "jj-fzf";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-aJyKVMg/yI2CmAx5TxN0w670Rq26ESdLzESgh8Jr4nE=";
   };
 
