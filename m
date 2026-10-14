From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] programs/zsh: update pkgs/by-name/zs/zsh-ai/package.nix
Date: Wed, 14 Oct 2026 19:35:19 +0000
Message-ID: <574117.patch.a662267f56ae@nixpkgs.nixlore.dev>
In-Reply-To: <574117@nixpkgs.nixlore.dev>
References: <574117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574117/commits/a662267f56ae0cfbe773282a40e503c82557fbc3
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/zs/zsh-ai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-ai/package.nix b/pkgs/by-name/zs/zsh-ai/package.nix
index dc3de371bd16..c7b2818bf6cd 100644
--- a/pkgs/by-name/zs/zsh-ai/package.nix
+++ b/pkgs/by-name/zs/zsh-ai/package.nix
@@ -27,11 +27,11 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Natural language shell command generator for Zsh using AI";
     homepage = "https://github.com/matheusml/zsh-ai";
-    license = licenses.mit;
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
     maintainers = with maintainers; [ _2hexed ];
   };
 }
