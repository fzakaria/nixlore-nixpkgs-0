From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodbus: 3.1.11 -> 3.1.12
Date: Fri, 13 Feb 2026 20:29:50 +0000
Message-ID: <490213.patch.150c3676187a@nixpkgs.nixlore.dev>
In-Reply-To: <490213@nixpkgs.nixlore.dev>
References: <490213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490213/commits/150c3676187a70cc2a9d3a7e0519b86cd6a988ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmodbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmodbus/package.nix b/pkgs/by-name/li/libmodbus/package.nix
index 2e1f1c851fe3..de1ce0718503 100644
--- a/pkgs/by-name/li/libmodbus/package.nix
+++ b/pkgs/by-name/li/libmodbus/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmodbus";
-  version = "3.1.11";
+  version = "3.1.12";
 
   src = fetchFromGitHub {
     owner = "stephane";
     repo = "libmodbus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-d/diR9yeV0WY0C6wqxYZfOjEKFeWTvN73MxcWtXPOJc=";
+    hash = "sha256-DqR0E8ODZFGDx3r92XS+rLRqPD55yOi+NhU0gMRK7KY=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
