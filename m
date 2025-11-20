From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] spasm-ng: unstable-2022-07-05 -> 0.5-beta.3-unstable-2022-07-05
Date: Thu, 20 Nov 2025 20:51:07 +0000
Message-ID: <463552.patch.191bfaf71afb@nixpkgs.nixlore.dev>
In-Reply-To: <463552@nixpkgs.nixlore.dev>
References: <463552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463552/commits/191bfaf71afba9cca8e1458162907889eb64e60a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spasm-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spasm-ng/package.nix b/pkgs/by-name/sp/spasm-ng/package.nix
index 5716072d4585..046dda2790c5 100644
--- a/pkgs/by-name/sp/spasm-ng/package.nix
+++ b/pkgs/by-name/sp/spasm-ng/package.nix
@@ -12,7 +12,7 @@
 stdenv.mkDerivation {
   pname = "spasm-ng";
 
-  version = "unstable-2022-07-05";
+  version = "0.5-beta.3-unstable-2022-07-05";
 
   src = fetchFromGitHub {
     owner = "alberthdev";
