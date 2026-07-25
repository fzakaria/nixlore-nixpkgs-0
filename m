From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pup: fix version scheme
Date: Sat, 25 Jul 2026 23:58:40 +0000
Message-ID: <545795.patch.f4bfa10dd4aa@nixpkgs.nixlore.dev>
In-Reply-To: <545795@nixpkgs.nixlore.dev>
References: <545795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545795/commits/f4bfa10dd4aa110ca85ab2f53611dc3ad259750e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pup/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pup/package.nix b/pkgs/by-name/pu/pup/package.nix
index bd9868d7178d..57554eec170b 100644
--- a/pkgs/by-name/pu/pup/package.nix
+++ b/pkgs/by-name/pu/pup/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "pup";
-  version = "unstable-2022-03-06";
+  version = "0.4.0-unstable-2022-03-06";
 
   src = fetchFromGitHub {
     owner = "ericchiang";
