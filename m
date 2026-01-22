From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] easysnap: substitute with --replace-fail
Date: Thu, 22 Jan 2026 13:37:24 +0000
Message-ID: <482681.patch.842dc238c7ad@nixpkgs.nixlore.dev>
In-Reply-To: <482681@nixpkgs.nixlore.dev>
References: <482681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482681/commits/842dc238c7ad3b88310185c7a783b5725686f036
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easysnap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easysnap/package.nix b/pkgs/by-name/ea/easysnap/package.nix
index 4a5b6cbd64dd..d6b44b8127a6 100644
--- a/pkgs/by-name/ea/easysnap/package.nix
+++ b/pkgs/by-name/ea/easysnap/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
 
     for i in $out/bin/*; do
       substituteInPlace $i \
-        --replace zfs ${zfs}/bin/zfs
+        --replace-fail zfs ${zfs}/bin/zfs
     done
   '';
 
