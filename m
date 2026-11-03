From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] untrunc-anthwlock: 0-unstable-2026-08-20 -> 0-unstable-2026-11-01
Date: Tue, 03 Nov 2026 04:40:24 +0000
Message-ID: <582545.patch.ee9ac44ebd5f@nixpkgs.nixlore.dev>
In-Reply-To: <582545@nixpkgs.nixlore.dev>
References: <582545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582545/commits/ee9ac44ebd5fcbe89e53fc3a538ed26f9bdb433e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/untrunc-anthwlock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/untrunc-anthwlock/package.nix b/pkgs/by-name/un/untrunc-anthwlock/package.nix
index e4337ae1214e..11692b659b66 100644
--- a/pkgs/by-name/un/untrunc-anthwlock/package.nix
+++ b/pkgs/by-name/un/untrunc-anthwlock/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "untrunc-anthwlock";
-  version = "0-unstable-2026-08-20";
+  version = "0-unstable-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "anthwlock";
     repo = "untrunc";
-    rev = "9d86ec9ef2ffed1bf8131abe80742c0574db52b6";
-    hash = "sha256-0qAgQnTURKxoKsjx+VUK59lwdTycLZEW0RChhFGlSi8=";
+    rev = "87a5d9202ae48495b9aa6b5880649dbdf32c82d0";
+    hash = "sha256-TlYh2SadBKOO9NivCRQZ/3Jpno0f+IonOewU+ax0/GI=";
   };
 
   nativeBuildInputs = [
