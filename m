From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercury: 22.01.8 -> 22.01.9
Date: Mon, 31 Aug 2026 02:30:12 +0000
Message-ID: <558218.patch.a121d48fa26b@nixpkgs.nixlore.dev>
In-Reply-To: <558218@nixpkgs.nixlore.dev>
References: <558218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558218/commits/a121d48fa26bd5b81e09266635d6040f0a85c691
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mercury/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mercury/package.nix b/pkgs/by-name/me/mercury/package.nix
index 45326948f2ba..412b20d5dd24 100644
--- a/pkgs/by-name/me/mercury/package.nix
+++ b/pkgs/by-name/me/mercury/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mercury";
-  version = "22.01.8";
+  version = "22.01.9";
 
   src = fetchurl {
     url = "https://dl.mercurylang.org/release/mercury-srcdist-${version}.tar.gz";
-    sha256 = "sha256-oJfozI7KAVLtlSfByvc+XJyD9q2h0xOiW4D+eQcvutg=";
+    sha256 = "sha256-WCY52JUw3WU5w68BuEH2guZVTDylwJvhJOeJ18pLK1g=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
