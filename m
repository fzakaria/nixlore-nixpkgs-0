From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] await: 2.8.0 -> 2.11.0
Date: Tue, 06 Oct 2026 03:37:14 +0000
Message-ID: <570732.patch.2b6e91303c73@nixpkgs.nixlore.dev>
In-Reply-To: <570732@nixpkgs.nixlore.dev>
References: <570732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570732/commits/2b6e91303c73a01329c336126c404935cd3aa000
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/await/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/await/package.nix b/pkgs/by-name/aw/await/package.nix
index 3384af15a4b0..b2befe2c3a1c 100644
--- a/pkgs/by-name/aw/await/package.nix
+++ b/pkgs/by-name/aw/await/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "await";
-  version = "2.8.0";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "slavaGanzin";
     repo = "await";
     tag = finalAttrs.version;
-    hash = "sha256-j8MuqU/Fv/bFJeNNkgMlWwmXlWGai9d54AeOyMhJ89I=";
+    hash = "sha256-wJIDH4HHNkWalZF4BzHvxc/kyUO9dpwehi+myQxMN98=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
