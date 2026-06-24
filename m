From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdcm: 3.2.7 -> 3.2.10
Date: Wed, 24 Jun 2026 03:50:59 +0000
Message-ID: <534810.patch.099d6ef4156c@nixpkgs.nixlore.dev>
In-Reply-To: <534810@nixpkgs.nixlore.dev>
References: <534810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534810/commits/099d6ef4156c39792edf62ecf5087ae2575f84af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdcm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdcm/package.nix b/pkgs/by-name/gd/gdcm/package.nix
index 15a1198dbe04..23fa9b44f6ac 100644
--- a/pkgs/by-name/gd/gdcm/package.nix
+++ b/pkgs/by-name/gd/gdcm/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if enablePython then "python-gdcm" else "gdcm";
-  version = "3.2.7";
+  version = "3.2.10";
 
   src = fetchFromGitHub {
     owner = "malaterre";
     repo = "GDCM";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j4n/IOLQiw+9j2hAS/fN2zWJI1xItFgm0BquPOZJr9E=";
+    hash = "sha256-cRMou+b+kA++ZFEKK1aX6ihfs9HH6iHU0NPbaDzrZoo=";
   };
 
   cmakeFlags = [
