From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zenmonitor: fix version scheme
Date: Tue, 14 Jul 2026 15:56:14 +0000
Message-ID: <541850.patch.026694a08ebb@nixpkgs.nixlore.dev>
In-Reply-To: <541850@nixpkgs.nixlore.dev>
References: <541850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541850/commits/026694a08ebbe1953fad96a859a386ac162807cb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenmonitor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zenmonitor/package.nix b/pkgs/by-name/ze/zenmonitor/package.nix
index 1dea44a53e2e..e2b9f6ed5f2d 100644
--- a/pkgs/by-name/ze/zenmonitor/package.nix
+++ b/pkgs/by-name/ze/zenmonitor/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "zenmonitor";
-  version = "unstable-2025-06-12";
+  version = "1.5.0-unstable-2025-06-12";
 
   src = fetchFromGitHub {
     owner = "detiam";
