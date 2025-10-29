From: "razahussain81238" <raza.hussain.81238@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Add python3 and util-linux to buildInputs for runtime dependencies
Date: Wed, 29 Oct 2025 08:08:27 +0000
Message-ID: <456681.patch.58435752aedf@nixpkgs.nixlore.dev>
In-Reply-To: <456681@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681/commits/58435752aedf633bc16e171a70ecd26a2f9cf223
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-fzf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index 8d574188dae9..7c9713055d52 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
     gawk
     gnused
     jujutsu
+    python3
+    util-linux
   ];
 
   postPatch = ''
