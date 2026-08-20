From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] likwid: 5.5.1 -> 5.5.2
Date: Thu, 20 Aug 2026 15:26:44 +0000
Message-ID: <554723.patch.58829b3f92b1@nixpkgs.nixlore.dev>
In-Reply-To: <554723@nixpkgs.nixlore.dev>
References: <554723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554723/commits/58829b3f92b18eafc8367e277fb0f8b65076c6af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/likwid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/likwid/package.nix b/pkgs/by-name/li/likwid/package.nix
index 49889914b1c7..bcf086b92d08 100644
--- a/pkgs/by-name/li/likwid/package.nix
+++ b/pkgs/by-name/li/likwid/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "likwid";
-  version = "5.5.1";
+  version = "5.5.2";
 
   src = fetchurl {
     url = "https://ftp.fau.de/pub/likwid/likwid-${finalAttrs.version}.tar.gz";
-    hash = "sha256-JceDDmOyA5b8/DsWrnnDm0IgqG03bOt81pSbX/mR23g=";
+    hash = "sha256-FRjj1PPxUxTr7SjdGjzTCazaK8CcLWk6r6E/DisXip8=";
   };
 
   nativeBuildInputs = [ perl ];
