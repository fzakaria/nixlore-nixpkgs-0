From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avrdude: 8.1 -> 8.2
Date: Sat, 11 Jul 2026 15:42:24 +0000
Message-ID: <540789.patch.6dc192bc4fe6@nixpkgs.nixlore.dev>
In-Reply-To: <540789@nixpkgs.nixlore.dev>
References: <540789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540789/commits/6dc192bc4fe6addbfd059b81142b3e9b829a086f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avrdude/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/avrdude/package.nix b/pkgs/by-name/av/avrdude/package.nix
index c7b2bc61b4f5..98f2afbcbb61 100644
--- a/pkgs/by-name/av/avrdude/package.nix
+++ b/pkgs/by-name/av/avrdude/package.nix
@@ -31,13 +31,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "avrdude";
-  version = "8.1";
+  version = "8.2";
 
   src = fetchFromGitHub {
     owner = "avrdudes";
     repo = "avrdude";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-i1q0NQKVd/wiOm1Amop3hW+FWuefFOQCCivuEtEH38k=";
+    sha256 = "sha256-wUKUlJYbBo3oBUs/hWWN2epj4ji/9gsOGr5wrF9kz34=";
   };
 
   nativeBuildInputs = [
