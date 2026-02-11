From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutemaze: 1.3.5 -> 1.3.6
Date: Wed, 11 Feb 2026 00:42:30 +0000
Message-ID: <489264.patch.1691645cdcae@nixpkgs.nixlore.dev>
In-Reply-To: <489264@nixpkgs.nixlore.dev>
References: <489264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489264/commits/1691645cdcae47a33d3ee0277ccbed675b46242a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutemaze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cutemaze/package.nix b/pkgs/by-name/cu/cutemaze/package.nix
index 6af04d14ba57..36b23ffb49f5 100644
--- a/pkgs/by-name/cu/cutemaze/package.nix
+++ b/pkgs/by-name/cu/cutemaze/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cutemaze";
-  version = "1.3.5";
+  version = "1.3.6";
 
   src = fetchurl {
     url = "https://gottcode.org/cutemaze/cutemaze-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-a+QIOD0TB0AGnqIUgtkMBZuPUCQbXp4NtZ6b0vk/J0c=";
+    hash = "sha256-Fl/fsKB04Kn4HwkNlpcuR3wTJFfn1gGgRGTwRUNDawY=";
   };
 
   nativeBuildInputs = [
