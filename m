From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amiri: fix source
Date: Thu, 20 Nov 2025 21:19:38 +0000
Message-ID: <463560.patch.ba2dae3fd2ec@nixpkgs.nixlore.dev>
In-Reply-To: <463560@nixpkgs.nixlore.dev>
References: <463560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463560/commits/ba2dae3fd2ecb0e22d4ef78be5c97721f5e19911
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original https://github.com/alif-type/amiri reports: "This repository is empty."
The replacement seems to be the new correct url as it provides a tarball with the same hash.
---
 pkgs/by-name/am/amiri/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amiri/package.nix b/pkgs/by-name/am/amiri/package.nix
index 5c1395a96b76..fab445ec5790 100644
--- a/pkgs/by-name/am/amiri/package.nix
+++ b/pkgs/by-name/am/amiri/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "1.003";
 
   src = fetchzip {
-    url = "https://github.com/alif-type/amiri/releases/download/${version}/Amiri-${version}.zip";
+    url = "https://github.com/aliftype/amiri/releases/download/${version}/Amiri-${version}.zip";
     hash = "sha256-BsYPMBlRdzlkvyleZIxGDuGjmqhDlEJ4udj8zoKUSzA=";
   };
 
