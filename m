From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: 16.1.3 -> 16.1.4
Date: Tue, 27 Oct 2026 07:16:23 +0000
Message-ID: <579567.patch.f117bb5806cf@nixpkgs.nixlore.dev>
In-Reply-To: <579567@nixpkgs.nixlore.dev>
References: <579567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579567/commits/f117bb5806cfb32a5e10f819cabc7754ac36af52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groonga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/groonga/package.nix b/pkgs/by-name/gr/groonga/package.nix
index 1c9125ed0c59..073724202e6e 100644
--- a/pkgs/by-name/gr/groonga/package.nix
+++ b/pkgs/by-name/gr/groonga/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "groonga";
-  version = "16.1.3";
+  version = "16.1.4";
 
   src = fetchurl {
     url = "https://packages.groonga.org/source/groonga/groonga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-YeHI8WceIte/TNjDUAK5Z00puoKuLL5oNdc9OkWvICs=";
+    hash = "sha256-ujZFBwLyoJTPaLOZ6a2tnLDmnXlqGaSc1kK1WnEK3z4=";
   };
 
   patches = [
