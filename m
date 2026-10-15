From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] seer: 2.6 -> 2.8
Date: Thu, 15 Oct 2026 22:13:28 +0000
Message-ID: <574631.patch.79f11b56f4da@nixpkgs.nixlore.dev>
In-Reply-To: <574631@nixpkgs.nixlore.dev>
References: <574631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574631/commits/79f11b56f4da102748ff3da6146b31cbfb4fcd49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seer/package.nix b/pkgs/by-name/se/seer/package.nix
index 991d70136bbb..b8d5535aeb92 100644
--- a/pkgs/by-name/se/seer/package.nix
+++ b/pkgs/by-name/se/seer/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "seer";
-  version = "2.6";
+  version = "2.8";
 
   src = fetchFromGitHub {
     owner = "epasveer";
     repo = "seer";
     rev = "v${version}";
-    sha256 = "sha256-QXVsjTJYGE/7nTKldlOGN6AnW8OthrBJruVbb/HiPdg=";
+    sha256 = "sha256-PlIA9N80EfKe7/EXYw3V3att9Qv6VHsm4mNzG2dyq/o=";
   };
 
   preConfigure = ''
