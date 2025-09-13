From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] foundationdb: fix `name`
Date: Sat, 13 Sep 2025 17:30:26 +0000
Message-ID: <442682.patch.37706f2c2aa1@nixpkgs.nixlore.dev>
In-Reply-To: <442682@nixpkgs.nixlore.dev>
References: <442682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442682/commits/37706f2c2aa10105c1b7ed7958d8b93663a9e664
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foundationdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index 06fb2e1d85f0..1682b4b3a69d 100644
--- a/pkgs/by-name/fo/foundationdb/package.nix
+++ b/pkgs/by-name/fo/foundationdb/package.nix
@@ -28,7 +28,7 @@ let
     isOdd patch;
 in
 stdenv.mkDerivation rec {
-  name = "foundationdb";
+  pname = "foundationdb";
   version = "7.3.42";
 
   src = fetchFromGitHub {
