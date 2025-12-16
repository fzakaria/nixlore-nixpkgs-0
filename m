From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] readline: 8.3p1 -> 8.3p3
Date: Tue, 16 Dec 2025 06:36:14 +0000
Message-ID: <471262.patch.eaac4295b2e0@nixpkgs.nixlore.dev>
In-Reply-To: <471262@nixpkgs.nixlore.dev>
References: <471262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471262/commits/eaac4295b2e03288a5f11c011f8bfbd70961657b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/readline-8.3-patches.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/readline/readline-8.3-patches.nix b/pkgs/development/libraries/readline/readline-8.3-patches.nix
index 39f31814ee83..54d5848238eb 100644
--- a/pkgs/development/libraries/readline/readline-8.3-patches.nix
+++ b/pkgs/development/libraries/readline/readline-8.3-patches.nix
@@ -2,4 +2,6 @@
 
 patch: [
   (patch "001" "1pl4midx7kc56bw4ansrdpdjpanv1vmp0p6jghrrgrnv0qqs1w11")
+  (patch "002" "0wklr6h8p2nafk57wzz038j58a1bkrk1mbxsgjzxxxm9dcwn8wz2")
+  (patch "003" "0afvmkj17wm1af0yrcayzzhzhmkwkackjlmidrsgcf6f04vf3pkj")
 ]
