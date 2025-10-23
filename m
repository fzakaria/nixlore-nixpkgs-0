From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-guest-oslogin: 20250821.00 -> 20260129.00
Date: Thu, 23 Oct 2025 01:33:12 +0000
Message-ID: <454737.patch.239f7bd16fb5@nixpkgs.nixlore.dev>
In-Reply-To: <454737@nixpkgs.nixlore.dev>
References: <454737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454737/commits/239f7bd16fb5835c41f9b08d224edf1f9714573a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-guest-oslogin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-guest-oslogin/package.nix b/pkgs/by-name/go/google-guest-oslogin/package.nix
index b2b9d1c9009b..2ccc4912a9dd 100644
--- a/pkgs/by-name/go/google-guest-oslogin/package.nix
+++ b/pkgs/by-name/go/google-guest-oslogin/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "google-guest-oslogin";
-  version = "20250821.00";
+  version = "20260129.00";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "guest-oslogin";
     rev = finalAttrs.version;
-    sha256 = "sha256-dvLr3rOzHs5gRbllxqmnkLlHUFYv9Hm2vz6AkwZoZy4=";
+    sha256 = "sha256-kRhX3EeQX9sNMY1HY8sZEzWve0KXa8yrJT89+ObqiP8=";
   };
 
   postPatch = ''
