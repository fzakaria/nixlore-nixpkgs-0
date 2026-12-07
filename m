From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brogue-ce: 1.15.1 -> 1.16
Date: Mon, 07 Dec 2026 16:03:50 +0000
Message-ID: <598809.patch.162cabfbdf3c@nixpkgs.nixlore.dev>
In-Reply-To: <598809@nixpkgs.nixlore.dev>
References: <598809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598809/commits/162cabfbdf3cb64b2444b1b0a49f7265bd61e460
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brogue-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brogue-ce/package.nix b/pkgs/by-name/br/brogue-ce/package.nix
index c57df0a4996b..6cfd5f0162d9 100644
--- a/pkgs/by-name/br/brogue-ce/package.nix
+++ b/pkgs/by-name/br/brogue-ce/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "brogue-ce";
-  version = "1.15.1";
+  version = "1.16";
 
   src = fetchFromGitHub {
     owner = "tmewett";
     repo = "BrogueCE";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-a+gzaBhQq9xgEVM20X+pbu7xzUcKzylxYk9qu9GQOAw=";
+    hash = "sha256-5Z2Z5Er0BcKb+MhRDbVTBOie5JpX6iT5uj2bFwBMeKY=";
   };
 
   postPatch = ''
