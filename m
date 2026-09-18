From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabnzbd: 5.1.2 -> 5.1.3
Date: Fri, 18 Sep 2026 04:02:27 +0000
Message-ID: <564431.patch.3076c1bfa4a2@nixpkgs.nixlore.dev>
In-Reply-To: <564431@nixpkgs.nixlore.dev>
References: <564431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564431/commits/3076c1bfa4a2677f400a7f96928c81db9b0fae75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabnzbd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index b82d9181aeb1..698d6b2d4c7a 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -74,14 +74,14 @@ let
   ];
 in
 stdenv.mkDerivation rec {
-  version = "5.1.2";
+  version = "5.1.3";
   pname = "sabnzbd";
 
   src = fetchFromGitHub {
     owner = "sabnzbd";
     repo = "sabnzbd";
     rev = version;
-    hash = "sha256-7U9SbvA3AGQmx99ayiBrPxx4HrCpKCSc6Qz/zpPFd0E=";
+    hash = "sha256-Ya7AagLwupKmkeOWPbsQB/lWyl/7egTGbcxXqM5yY54=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
