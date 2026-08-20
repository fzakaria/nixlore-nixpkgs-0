From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lukesmithxyz-st: Fix invalid unstable version scheme
Date: Thu, 20 Aug 2026 23:12:44 +0000
Message-ID: <554857.patch.996aa29f91b9@nixpkgs.nixlore.dev>
In-Reply-To: <554857@nixpkgs.nixlore.dev>
References: <554857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554857/commits/996aa29f91b985b24311bf36013d893796d3f691
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lukesmithxyz-st/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lukesmithxyz-st/package.nix b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
index 08d170cc084f..a1dcecb04661 100644
--- a/pkgs/by-name/lu/lukesmithxyz-st/package.nix
+++ b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "lukesmithxyz-st";
-  version = "0.pre+unstable=2021-08-10";
+  version = "0-unstable-2021-08-10";
 
   src = fetchFromGitHub {
     owner = "LukeSmithxyz";
