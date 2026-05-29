From: "Adam Rizkalla" <ajarizzo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] zenoh-cpp: 1.4.0 -> 1.9.0
Date: Fri, 29 May 2026 07:12:01 +0000
Message-ID: <525450.patch.8b3316f9fb0a@nixpkgs.nixlore.dev>
In-Reply-To: <525450@nixpkgs.nixlore.dev>
References: <525450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525450/commits/8b3316f9fb0a86db2c71d6ba43a5eb2c207ed6be
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Adam Rizkalla <ajarizzo@gmail.com>
---
 pkgs/by-name/ze/zenoh-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-cpp/package.nix b/pkgs/by-name/ze/zenoh-cpp/package.nix
index fcfd64f6f13b..5dd17a57ae9a 100644
--- a/pkgs/by-name/ze/zenoh-cpp/package.nix
+++ b/pkgs/by-name/ze/zenoh-cpp/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenoh-cpp";
-  version = "1.4.0"; # nixpkgs-update: no auto update
+  version = "1.9.0"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-cpp";
     tag = finalAttrs.version;
-    hash = "sha256-rznvif87UZbYzZB4yHG4R850qm6Z3beJ1NSG4wrf58M=";
+    hash = "sha256-MwQKTxrQqfoASCRk+vBeS9EHvmh6sqrpqygQVrdGkWw=";
   };
 
   cmakeFlags = [
