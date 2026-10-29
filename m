From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-rime: 0-unstable-2026-10-08 -> 0-unstable-2026-10-29
Date: Thu, 29 Oct 2026 19:44:28 +0000
Message-ID: <580652.patch.e14f22d8fbca@nixpkgs.nixlore.dev>
In-Reply-To: <580652@nixpkgs.nixlore.dev>
References: <580652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580652/commits/e14f22d8fbca14673c4bc95c3fccfeeb3d4bbc62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-rime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-rime/package.nix b/pkgs/by-name/oh/oh-my-rime/package.nix
index caad31b61757..a8579d510123 100644
--- a/pkgs/by-name/oh/oh-my-rime/package.nix
+++ b/pkgs/by-name/oh/oh-my-rime/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "oh-my-rime";
-  version = "0-unstable-2026-10-08";
+  version = "0-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "Mintimate";
     repo = "oh-my-rime";
-    rev = "361b5c0ec2e6fb18e1b34ab32651fdc132e78f10";
-    hash = "sha256-ie5ZkjHSZinGs684UahJOXGmVtYh5tzjDKG7NeZT4hQ=";
+    rev = "cb4f7dda2fb74332cda0a7712ffc89ea5ded856f";
+    hash = "sha256-JTHGHeY+2Zv4z/TCoaRypHWfcMqqzagyKwxtWRVFzL8=";
   };
 
   installPhase = # bash
