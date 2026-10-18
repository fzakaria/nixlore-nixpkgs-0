From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptsd: 3.1.0 -> 3.1.1
Date: Sun, 18 Oct 2026 20:13:58 +0000
Message-ID: <575736.patch.5846d62f5a2a@nixpkgs.nixlore.dev>
In-Reply-To: <575736@nixpkgs.nixlore.dev>
References: <575736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575736/commits/5846d62f5a2a557c71857de3156656d63bbfa14c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iptsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/iptsd/package.nix b/pkgs/by-name/ip/iptsd/package.nix
index e3942e11bc9e..6cb57be2d5eb 100644
--- a/pkgs/by-name/ip/iptsd/package.nix
+++ b/pkgs/by-name/ip/iptsd/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iptsd";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "linux-surface";
     repo = "iptsd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2yYO1xb576IHaJquTrQtmAjJITGdW06I3eHD+HR88xI=";
+    hash = "sha256-NoqHESTMXyIC9K2ZLzau8ZTdGxPW6Jsh0Y/9bQzcqtI=";
   };
 
   nativeBuildInputs = [
