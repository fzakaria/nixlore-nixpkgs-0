From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pspg: 5.8.16 -> 5.9.0
Date: Thu, 22 Oct 2026 12:42:06 +0000
Message-ID: <577357.patch.4ea4c96ef874@nixpkgs.nixlore.dev>
In-Reply-To: <577357@nixpkgs.nixlore.dev>
References: <577357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577357/commits/4ea4c96ef874a4686633279ca45e155f688fea7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pspg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pspg/package.nix b/pkgs/by-name/ps/pspg/package.nix
index 122007e0448f..3f0b191984db 100644
--- a/pkgs/by-name/ps/pspg/package.nix
+++ b/pkgs/by-name/ps/pspg/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pspg";
-  version = "5.8.16";
+  version = "5.9.0";
 
   src = fetchFromGitHub {
     owner = "okbob";
     repo = "pspg";
     rev = finalAttrs.version;
-    sha256 = "sha256-7x1hTEl2WoOXZTbPfb/t0w4tl09paDD/uIPuyhLlMbk=";
+    sha256 = "sha256-LcQnsSlaBvBCqg/fEj6xhzvVs6qZe73bT61Fz707XpM=";
   };
 
   nativeBuildInputs = [
