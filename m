From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] tcp_wrappers: make use of its own license
Date: Sat, 04 Oct 2025 14:58:24 +0000
Message-ID: <448555.patch.b54fc33379a5@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/b54fc33379a519ba229518f7745093c45e2762aa
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcp_wrappers/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcp_wrappers/package.nix b/pkgs/by-name/tc/tcp_wrappers/package.nix
index 1bfadfbf5ef2..e9319aaa4974 100644
--- a/pkgs/by-name/tc/tcp_wrappers/package.nix
+++ b/pkgs/by-name/tc/tcp_wrappers/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     '';
 
     homepage = "ftp://ftp.porcupine.org/pub/security/index.html";
-    license = "BSD-style";
+    license = lib.licenses.tcpWrappers;
     platforms = lib.platforms.linux;
   };
 }
