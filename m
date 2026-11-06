From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigil: 2.8.1 -> 2.8.6
Date: Fri, 06 Nov 2026 00:39:07 +0000
Message-ID: <583832.patch.9e9999d18f99@nixpkgs.nixlore.dev>
In-Reply-To: <583832@nixpkgs.nixlore.dev>
References: <583832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583832/commits/9e9999d18f992d2731f15757f6e6f46ab31a1705
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sigil/package.nix b/pkgs/by-name/si/sigil/package.nix
index c602e547a85f..d354e7361613 100644
--- a/pkgs/by-name/si/sigil/package.nix
+++ b/pkgs/by-name/si/sigil/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sigil";
-  version = "2.8.1";
+  version = "2.8.6";
 
   src = fetchFromGitHub {
     repo = "Sigil";
     owner = "Sigil-Ebook";
     tag = finalAttrs.version;
-    hash = "sha256-x1/BwWBLb0up7VSTtwJu71+EdHOgEbrZO/W6Pi1lGLo=";
+    hash = "sha256-NMQs6yeg7ZnenoSmTNHpFeHipVjLMIMDNrv3ERlfvTY=";
   };
 
   pythonPath = with python3Packages; [
