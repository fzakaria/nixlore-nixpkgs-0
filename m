From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kjv: fix version scheme
Date: Sat, 25 Jul 2026 23:19:08 +0000
Message-ID: <545782.patch.45d63d1e237f@nixpkgs.nixlore.dev>
In-Reply-To: <545782@nixpkgs.nixlore.dev>
References: <545782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545782/commits/45d63d1e237f3fa1375a526ed419b7483cd54593
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kj/kjv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kj/kjv/package.nix b/pkgs/by-name/kj/kjv/package.nix
index 0fe0138020c0..04ce5bbdbc06 100644
--- a/pkgs/by-name/kj/kjv/package.nix
+++ b/pkgs/by-name/kj/kjv/package.nix
@@ -22,7 +22,7 @@ in
 
 stdenv.mkDerivation {
   pname = "kjv";
-  version = "unstable-2021-03-11";
+  version = "0-unstable-2021-03-11";
 
   src = fetchFromGitHub {
     owner = "layeh";
