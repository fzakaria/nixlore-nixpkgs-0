From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-rime: 0-unstable-2026-09-29 -> 0-unstable-2026-10-08
Date: Sat, 17 Oct 2026 15:21:27 +0000
Message-ID: <575302.patch.07e80c967132@nixpkgs.nixlore.dev>
In-Reply-To: <575302@nixpkgs.nixlore.dev>
References: <575302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575302/commits/07e80c967132dc2eadaade2b7ec6982031741a40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-rime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-rime/package.nix b/pkgs/by-name/oh/oh-my-rime/package.nix
index c0d8fbbe0713..caad31b61757 100644
--- a/pkgs/by-name/oh/oh-my-rime/package.nix
+++ b/pkgs/by-name/oh/oh-my-rime/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "oh-my-rime";
-  version = "0-unstable-2026-09-29";
+  version = "0-unstable-2026-10-08";
 
   src = fetchFromGitHub {
     owner = "Mintimate";
     repo = "oh-my-rime";
-    rev = "0b1d78474f5c11bdca78593b525bc2186be6c111";
-    hash = "sha256-h2sjPV0+x7LtJIEIKXc9pCfpncWcZNOW9J3h/9cCK1g=";
+    rev = "361b5c0ec2e6fb18e1b34ab32651fdc132e78f10";
+    hash = "sha256-ie5ZkjHSZinGs684UahJOXGmVtYh5tzjDKG7NeZT4hQ=";
   };
 
   installPhase = # bash
