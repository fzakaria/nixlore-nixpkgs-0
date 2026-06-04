From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orbstack: 2.1.3-20115 -> 2.2.1-20628
Date: Thu, 04 Jun 2026 14:05:07 +0000
Message-ID: <527982.patch.1a80d9fbfd4d@nixpkgs.nixlore.dev>
In-Reply-To: <527982@nixpkgs.nixlore.dev>
References: <527982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527982/commits/1a80d9fbfd4d89be4e05646288ea28861937537f
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbstack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
index dbef9737c3c7..1a8e521faeeb 100644
--- a/pkgs/by-name/or/orbstack/package.nix
+++ b/pkgs/by-name/or/orbstack/package.nix
@@ -6,15 +6,15 @@
 }:
 let
   inherit (stdenvNoCC.hostPlatform) system;
-  version = "2.1.3-20115";
+  version = "2.2.1-20628";
   sourceData = {
     aarch64-darwin = {
       arch = "arm64";
-      hash = "sha256-9JTbgE/Ehu8viOq5A9GGpph8eG3jmGj/iDQWpeuacxc=";
+      hash = "sha256-W8FxnDyYfExgxlvp/dZbRzCZDhaX7Byxwz5rujG/krU=";
     };
     x86_64-darwin = {
       arch = "amd64";
-      hash = "sha256-Wi76W+z5Xs66gjtyxUZIo+K3ziHb3GAn83k7k5Xopjk=";
+      hash = "sha256-8woVgREEpJT+IGaVsash/PruEuye+8uhKaADTrtoMZs=";
     };
   };
   sources = lib.mapAttrs (
