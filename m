From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pagemon: 0.02.05 -> 0.02.06
Date: Tue, 03 Mar 2026 00:40:24 +0000
Message-ID: <496033.patch.cbe3c9f28de0@nixpkgs.nixlore.dev>
In-Reply-To: <496033@nixpkgs.nixlore.dev>
References: <496033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496033/commits/cbe3c9f28de044411f873562e70c28cad4742c7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pagemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pagemon/package.nix b/pkgs/by-name/pa/pagemon/package.nix
index 2cd0481d1335..a051eee3f9da 100644
--- a/pkgs/by-name/pa/pagemon/package.nix
+++ b/pkgs/by-name/pa/pagemon/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pagemon";
-  version = "0.02.05";
+  version = "0.02.06";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "pagemon";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-Crr1312wZ1IIwvODAUooZ0Lr75W0qdDQrr1sszaNHa4=";
+    hash = "sha256-nlgrPGctgP6F90LTkVXVZ1MVbkr8yDF/AI+yrvnU5Hs=";
   };
 
   buildInputs = [ ncurses ];
