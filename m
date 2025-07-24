From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkhttpd: 1.16 -> 1.17
Date: Thu, 24 Jul 2025 14:42:47 +0000
Message-ID: <428082.patch.60cb43f76ac6@nixpkgs.nixlore.dev>
In-Reply-To: <428082@nixpkgs.nixlore.dev>
References: <428082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428082/commits/60cb43f76ac6b395de550a20ec954bcf1afc1149
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkhttpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darkhttpd/package.nix b/pkgs/by-name/da/darkhttpd/package.nix
index 5adf1b1be34e..4184517423ac 100644
--- a/pkgs/by-name/da/darkhttpd/package.nix
+++ b/pkgs/by-name/da/darkhttpd/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "darkhttpd";
-  version = "1.16";
+  version = "1.17";
 
   src = fetchFromGitHub {
     owner = "emikulic";
     repo = "darkhttpd";
     rev = "v${version}";
-    sha256 = "sha256-dcNoGU08tu950PlwSghoZwGSaSbP8NJ5qhWUi3bAtZY=";
+    sha256 = "sha256-d5pDUY1EbVjykb4in4hhbgbjIXJtj133nRAQ84ASicQ=";
   };
 
   enableParallelBuilding = true;
