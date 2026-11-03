From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pspg: 5.9.0 -> 5.9.1
Date: Tue, 03 Nov 2026 18:49:38 +0000
Message-ID: <582789.patch.87b00d721cae@nixpkgs.nixlore.dev>
In-Reply-To: <582789@nixpkgs.nixlore.dev>
References: <582789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582789/commits/87b00d721caed2259fcd363c0a1ea6ea62c1c9e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pspg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pspg/package.nix b/pkgs/by-name/ps/pspg/package.nix
index 3f0b191984db..4d7efba65f9c 100644
--- a/pkgs/by-name/ps/pspg/package.nix
+++ b/pkgs/by-name/ps/pspg/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pspg";
-  version = "5.9.0";
+  version = "5.9.1";
 
   src = fetchFromGitHub {
     owner = "okbob";
     repo = "pspg";
     rev = finalAttrs.version;
-    sha256 = "sha256-LcQnsSlaBvBCqg/fEj6xhzvVs6qZe73bT61Fz707XpM=";
+    sha256 = "sha256-Vta5sAfsJWiu+iUYPA5cxUxpk098FTIIYZwNtKRzIJw=";
   };
 
   nativeBuildInputs = [
