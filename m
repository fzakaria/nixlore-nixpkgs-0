From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodbus: 3.1.12 -> 3.2.0
Date: Thu, 02 Jul 2026 15:02:15 +0000
Message-ID: <537835.patch.1e061f681d64@nixpkgs.nixlore.dev>
In-Reply-To: <537835@nixpkgs.nixlore.dev>
References: <537835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537835/commits/1e061f681d644baad798f0ee8abbe01d44370ecf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmodbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmodbus/package.nix b/pkgs/by-name/li/libmodbus/package.nix
index de1ce0718503..fea94ba5b2e3 100644
--- a/pkgs/by-name/li/libmodbus/package.nix
+++ b/pkgs/by-name/li/libmodbus/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmodbus";
-  version = "3.1.12";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "stephane";
     repo = "libmodbus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DqR0E8ODZFGDx3r92XS+rLRqPD55yOi+NhU0gMRK7KY=";
+    hash = "sha256-eGbgQpXBHxVnXRQKzzF2zfSVlaQNTu1CwrU0ZxaqA3Y=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
