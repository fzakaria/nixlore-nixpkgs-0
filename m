From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-manager-tui: 1.2.5 -> 1.3.0
Date: Sat, 10 Oct 2026 13:13:42 +0000
Message-ID: <572483.patch.e86f135c43bc@nixpkgs.nixlore.dev>
In-Reply-To: <572483@nixpkgs.nixlore.dev>
References: <572483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572483/commits/e86f135c43bc9b6a898fe88a1e709d8efea87ed0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemd-manager-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemd-manager-tui/package.nix b/pkgs/by-name/sy/systemd-manager-tui/package.nix
index 3ef1a4a86123..ccd5758311bc 100644
--- a/pkgs/by-name/sy/systemd-manager-tui/package.nix
+++ b/pkgs/by-name/sy/systemd-manager-tui/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "systemd-manager-tui";
-  version = "1.2.5";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "Matheus-git";
     repo = "systemd-manager-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gu6MP5noy0FjRaDQ65KRAV49GObZF3Q9WGgyNBgLHPE=";
+    hash = "sha256-d9X49n0a6nq37dpDM6U38qdkdS2Pxbe9WbHtOI9lnDo=";
   };
 
-  cargoHash = "sha256-qN97kNdQrKzKSRBmpjv+8tFm9oTMEGNXOTh7YwAfHQo=";
+  cargoHash = "sha256-tI97RZuEv9iDtjb9VzLmhEmEVW1PlA0mgt+li14rEvM=";
 
   meta = {
     homepage = "https://github.com/Matheus-git/systemd-manager-tui";
