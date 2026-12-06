From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] untrunc-anthwlock: 0-unstable-2026-11-01 -> 0-unstable-2026-12-02
Date: Sun, 06 Dec 2026 17:48:35 +0000
Message-ID: <598392.patch.3340b32a70f5@nixpkgs.nixlore.dev>
In-Reply-To: <598392@nixpkgs.nixlore.dev>
References: <598392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598392/commits/3340b32a70f5e07ad87a30e0808249b2f13a0fe3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/untrunc-anthwlock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/untrunc-anthwlock/package.nix b/pkgs/by-name/un/untrunc-anthwlock/package.nix
index 11692b659b66..cb12af7d6238 100644
--- a/pkgs/by-name/un/untrunc-anthwlock/package.nix
+++ b/pkgs/by-name/un/untrunc-anthwlock/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "untrunc-anthwlock";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "anthwlock";
     repo = "untrunc";
-    rev = "87a5d9202ae48495b9aa6b5880649dbdf32c82d0";
-    hash = "sha256-TlYh2SadBKOO9NivCRQZ/3Jpno0f+IonOewU+ax0/GI=";
+    rev = "80844ce6412488331c51c1a831cb6ca0ee073dde";
+    hash = "sha256-G57iH8OD6qyr5/PVsjHkbn7Toj1HLG8ZfoHy+Qaqd74=";
   };
 
   nativeBuildInputs = [
