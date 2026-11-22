From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hm: 19.0 -> 20.0
Date: Sun, 22 Nov 2026 10:37:14 +0000
Message-ID: <591686.patch.2f4862b179cb@nixpkgs.nixlore.dev>
In-Reply-To: <591686@nixpkgs.nixlore.dev>
References: <591686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591686/commits/2f4862b179cbf962ee0742ef07eb3f75e72c5fc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hm/hm/package.nix b/pkgs/by-name/hm/hm/package.nix
index 4e0ddc9c2901..c0bf404a2305 100644
--- a/pkgs/by-name/hm/hm/package.nix
+++ b/pkgs/by-name/hm/hm/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hm";
-  version = "19.0";
+  version = "20.0";
 
   src = fetchFromGitLab {
     domain = "vcgit.hhi.fraunhofer.de";
     owner = "jvet";
     repo = "HM";
     tag = "HM-${finalAttrs.version}";
-    hash = "sha256-WrERof59/UOC1SRx7NIptKSCuMUMQ/1DRQStBDkUPKo=";
+    hash = "sha256-BMpXrQJnt6ISHvtkPlF3bQMLpNEUZi5h9+V3wg/GXFo=";
   };
 
   postPatch = ''
