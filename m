From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ollama: remove unused argument
Date: Tue, 14 Oct 2025 16:46:48 +0000
Message-ID: <452000.patch.5d4af1da7dad@nixpkgs.nixlore.dev>
In-Reply-To: <452000@nixpkgs.nixlore.dev>
References: <452000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452000/commits/5d4af1da7dad394c0e6ab14f74b6c238150fd8cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index ea2f179ec54f..b2df4174eedc 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   fetchFromGitHub,
   buildEnv,
-  linkFarm,
   makeWrapper,
   stdenv,
   addDriverRunpath,
