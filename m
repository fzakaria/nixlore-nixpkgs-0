From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/44] i3-easyfocus: switch to hash
Date: Wed, 18 Feb 2026 16:33:05 +0000
Message-ID: <491803.patch.fbd72b7af66a@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/fbd72b7af66ad6b6a9bed947f7a02b2e3562c312
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-easyfocus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-easyfocus/package.nix b/pkgs/by-name/i3/i3-easyfocus/package.nix
index 7689be9806e0..76504ef027a8 100644
--- a/pkgs/by-name/i3/i3-easyfocus/package.nix
+++ b/pkgs/by-name/i3/i3-easyfocus/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     owner = "cornerman";
     repo = "i3-easyfocus";
     rev = "fffb468f7274f9d7c9b92867c8cb9314ec6cf81a";
-    sha256 = "1db23vzzmp0hnfss1fkd80za6d2pajx7hdwikw50pk95jq0w8wfm";
+    hash = "sha256-1XHEAZYlzQsKn5E3eLpUVzSjPkBtuqC1sxDc+v8eYrU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
