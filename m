From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mmixware: unstable-2021-06-18 -> 1.0-unstable-2021-06-18
Date: Thu, 20 Nov 2025 20:51:05 +0000
Message-ID: <463552.patch.5da0c79907e1@nixpkgs.nixlore.dev>
In-Reply-To: <463552@nixpkgs.nixlore.dev>
References: <463552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463552/commits/5da0c79907e1becbf876b27a56c5853229c3e0b4
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmixware/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mm/mmixware/package.nix b/pkgs/by-name/mm/mmixware/package.nix
index 3349f3fbc02a..93f7168c0f20 100644
--- a/pkgs/by-name/mm/mmixware/package.nix
+++ b/pkgs/by-name/mm/mmixware/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "mmixware";
-  version = "unstable-2021-06-18";
+  version = "1.0-unstable-2021-06-18";
 
   src = fetchFromGitLab {
     domain = "gitlab.lrz.de";
