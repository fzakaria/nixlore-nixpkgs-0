From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xournalpp: 1.2.9 -> 1.2.10
Date: Sun, 07 Dec 2025 15:30:29 +0000
Message-ID: <468704.patch.4a52646221a2@nixpkgs.nixlore.dev>
In-Reply-To: <468704@nixpkgs.nixlore.dev>
References: <468704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468704/commits/4a52646221a27cb574ff6049a2b317655908da52
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xournalpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xournalpp/package.nix b/pkgs/by-name/xo/xournalpp/package.nix
index 325a6280db26..11f21e9c1004 100644
--- a/pkgs/by-name/xo/xournalpp/package.nix
+++ b/pkgs/by-name/xo/xournalpp/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xournalpp";
-  version = "1.2.9";
+  version = "1.2.10";
 
   src = fetchFromGitHub {
     owner = "xournalpp";
     repo = "xournalpp";
     rev = "v${version}";
-    hash = "sha256-YrLGa/BeZX3UeHY+n8LDStRJhEZfPe4Xjx20KtYBPow=";
+    hash = "sha256-3M7ycbwKSmu8WUqC3anAi6GLPOex7gEndw/tDv0Ri7Q=";
   };
 
   postPatch = ''
