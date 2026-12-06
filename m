From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2026-10-10 -> 0-unstable-2026-11-29
Date: Sun, 06 Dec 2026 09:59:52 +0000
Message-ID: <598267.patch.533d8f01c5c3@nixpkgs.nixlore.dev>
In-Reply-To: <598267@nixpkgs.nixlore.dev>
References: <598267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598267/commits/533d8f01c5c30af1d102cb3858234f77a9387691
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index 523675c2899d..b5a21540b04f 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -11,13 +11,13 @@ in
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2026-10-10";
+  version = "0-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "6da5d6cedb853380ed1b5b9b6979cb1a9c028353";
-    hash = "sha256-zEgTdBf8Qjd++kaWkPY+2FEOgPYufspNQPFG52QZkUo=";
+    rev = "40a921789af817afbd8691a2f2a08b63812f1cc0";
+    hash = "sha256-pUQQlKGfCMre65FZhiTRg6oO4WeBluaJyXNlGAwHuFY=";
   };
 
   propagatedBuildInputs = [ lua ];
