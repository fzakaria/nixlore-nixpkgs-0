From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conglomerate: fix version
Date: Tue, 28 Jul 2026 23:50:42 +0000
Message-ID: <546880.patch.b3e5f2254a47@nixpkgs.nixlore.dev>
In-Reply-To: <546880@nixpkgs.nixlore.dev>
References: <546880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546880/commits/b3e5f2254a4734769ec164a47721b03aca5d7ccc
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conglomerate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/conglomerate/package.nix b/pkgs/by-name/co/conglomerate/package.nix
index a200d9fe49c9..3a9d64aa14be 100644
--- a/pkgs/by-name/co/conglomerate/package.nix
+++ b/pkgs/by-name/co/conglomerate/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation {
   pname = "conglomerate";
-  version = "unstable-2023-01-19";
+  version = "1.6.80-unstable-2023-01-19";
 
   src = fetchFromGitHub {
     owner = "BIC-MNI";
