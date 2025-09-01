From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lr: 1.6 -> 2.0
Date: Mon, 01 Sep 2025 00:59:53 +0000
Message-ID: <439029.patch.e9e10127d7bd@nixpkgs.nixlore.dev>
In-Reply-To: <439029@nixpkgs.nixlore.dev>
References: <439029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439029/commits/e9e10127d7bdc4d3137dcb91cd36c229acbfee8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lr/lr/package.nix b/pkgs/by-name/lr/lr/package.nix
index b4b2807f3f50..13961bb88cf8 100644
--- a/pkgs/by-name/lr/lr/package.nix
+++ b/pkgs/by-name/lr/lr/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lr";
-  version = "1.6";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "chneukirchen";
     repo = "lr";
     rev = "v${version}";
-    sha256 = "sha256-TcP0jLFemdmWzGa4/RX7N6xUUTgKsI7IEOD7GfuuPWI=";
+    sha256 = "sha256-riKXHcpVb5qe9UOEAAZ8+kjSylYRKRrdiwAB43Y4aRY=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
