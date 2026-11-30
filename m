From: =?utf-8?q?Marcel_M=C3=BCller?= <neikos@neikos.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsseries: Add missing passthru.saneBackendNames
Date: Mon, 30 Nov 2026 07:36:14 +0000
Message-ID: <595446.patch.ad1733414190@nixpkgs.nixlore.dev>
In-Reply-To: <595446@nixpkgs.nixlore.dev>
References: <595446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595446/commits/ad17334141904ecce04bebc5b6790975156b169e
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcel Müller <neikos@neikos.email>
---
 pkgs/by-name/ds/dsseries/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ds/dsseries/package.nix b/pkgs/by-name/ds/dsseries/package.nix
index a708c1fccf0b..e4db1504d3fe 100644
--- a/pkgs/by-name/ds/dsseries/package.nix
+++ b/pkgs/by-name/ds/dsseries/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  passthru.saneBackendNames = [ "dsseries" ];
+
   meta = {
     description = "Brother DSSeries SANE backend driver";
     homepage = "http://www.brother.com";
