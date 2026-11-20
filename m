From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeezelite: 2.0.0.1612 -> 2.0.0.1613
Date: Fri, 20 Nov 2026 22:50:34 +0000
Message-ID: <591052.patch.ce253af9d8db@nixpkgs.nixlore.dev>
In-Reply-To: <591052@nixpkgs.nixlore.dev>
References: <591052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591052/commits/ce253af9d8db9c77f57d0d3c9e98e0807152e3fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squeezelite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/squeezelite/package.nix b/pkgs/by-name/sq/squeezelite/package.nix
index bbc5078f6a3a..ad82db6bb44d 100644
--- a/pkgs/by-name/sq/squeezelite/package.nix
+++ b/pkgs/by-name/sq/squeezelite/package.nix
@@ -39,13 +39,13 @@ stdenv.mkDerivation {
   pname = binName;
   # versions are specified in `squeezelite.h`
   # see https://github.com/ralph-irving/squeezelite/issues/29
-  version = "2.0.0.1612";
+  version = "2.0.0.1613";
 
   src = fetchFromGitHub {
     owner = "ralph-irving";
     repo = "squeezelite";
-    rev = "cc7ee7c0d00bd2aa691a574a7d429d5cd13c858b";
-    hash = "sha256-qc01N3sv2cd4spBrxXn+vR8kgiEWv7NaZsHOh/d+OwQ=";
+    rev = "b02a9ac77794c9914fa2b70caa98010e9f23cc2d";
+    hash = "sha256-0jAey0GYQDPDkU5GguIBQmnkOFtCVcKowsBqXSC9D9Y=";
   };
 
   buildInputs = [
