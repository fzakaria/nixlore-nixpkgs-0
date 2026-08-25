From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tamgamp-lv2: fix invalid unstable version scheme
Date: Tue, 25 Aug 2026 13:06:57 +0000
Message-ID: <556402.patch.e5992792a0c3@nixpkgs.nixlore.dev>
In-Reply-To: <556402@nixpkgs.nixlore.dev>
References: <556402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556402/commits/e5992792a0c312f9d0ffa584dd795f976b946d40
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/ta/tamgamp-lv2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tamgamp-lv2/package.nix b/pkgs/by-name/ta/tamgamp-lv2/package.nix
index 9afcf0dd810b..341507d50a51 100644
--- a/pkgs/by-name/ta/tamgamp-lv2/package.nix
+++ b/pkgs/by-name/ta/tamgamp-lv2/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "tamgamp.lv2";
-  version = "unstable-2020-06-14";
+  version = "0-unstable-2020-06-14";
 
   src = fetchFromGitHub {
     owner = "sadko4u";
