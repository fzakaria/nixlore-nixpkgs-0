From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.source: 0-unstable-2026-06-21 -> 0-unstable-2026-07-03
Date: Tue, 16 Jun 2026 05:14:25 +0000
Message-ID: <532189.patch.3bade317fdc4@nixpkgs.nixlore.dev>
In-Reply-To: <532189@nixpkgs.nixlore.dev>
References: <532189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532189/commits/3bade317fdc455e5d4aa4e894fd8bea40eceba53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index 7e51dc43b61e..f1f35969bd49 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -7,15 +7,15 @@ let
   originalDrv = fetchFromGitHub {
     owner = "Aylur";
     repo = "astal";
-    rev = "11842ae3045c1367fb3a62a2302dba0d9ccb4a33";
-    hash = "sha256-FGZHls4eQJ8y3pvf5h3b83PfXlve3vD/Gj3g1qoAK6o=";
+    rev = "04454c22094401cc8e682cfe1f8ecc3194cac5f9";
+    hash = "sha256-bXd034/ARs18ZQ7hWUAw9NwyfBmcKQws8DQHzwYp6jM=";
   };
 in
 originalDrv.overrideAttrs (
   final: prev: {
     name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
     pname = "astal-source";
-    version = "0-unstable-2026-06-21";
+    version = "0-unstable-2026-07-03";
 
     meta = prev.meta // {
       description = "Building blocks for creating custom desktop shells (source)";
