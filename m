From: "Dan Eidelman" <91460846+DanEidelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] memtier-benchmark: 2.2.2 -> 2.3.1
Date: Tue, 02 Jun 2026 08:50:12 +0000
Message-ID: <527057.patch.3c26bfdda84e@nixpkgs.nixlore.dev>
In-Reply-To: <527057@nixpkgs.nixlore.dev>
References: <527057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527057/commits/3c26bfdda84e1c7b582398136d35b644727afe6d
X-GitHub-Login: DanEidelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtier-benchmark/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/me/memtier-benchmark/package.nix b/pkgs/by-name/me/memtier-benchmark/package.nix
index 1a0384bfb14c..b8e9dec45ae7 100644
--- a/pkgs/by-name/me/memtier-benchmark/package.nix
+++ b/pkgs/by-name/me/memtier-benchmark/package.nix
@@ -21,11 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-N5oSAtlB8CSUSMQGxKHKHGakmUGJOq80LSkCdJw4H7U=";
   };
 
-  patchPhase = ''
-    substituteInPlace ./configure.ac \
-      --replace '1.2.8' '${finalAttrs.version}'
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
