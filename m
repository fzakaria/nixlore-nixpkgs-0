From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odhcp6c: 0-unstable-2025-02-06 -> 0-unstable-2025-10-03
Date: Tue, 07 Oct 2025 03:41:40 +0000
Message-ID: <449341.patch.29f94a72579e@nixpkgs.nixlore.dev>
In-Reply-To: <449341@nixpkgs.nixlore.dev>
References: <449341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449341/commits/29f94a72579eb3a6aea75887fcf34f2df005929b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odhcp6c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odhcp6c/package.nix b/pkgs/by-name/od/odhcp6c/package.nix
index 071e3e1b8576..96326237c4e6 100644
--- a/pkgs/by-name/od/odhcp6c/package.nix
+++ b/pkgs/by-name/od/odhcp6c/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "odhcp6c";
-  version = "0-unstable-2025-02-06";
+  version = "0-unstable-2025-10-03";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/odhcp6c.git";
-    rev = "8aa8b706727a6a6a841be42ef35a629ed635db3e";
-    hash = "sha256-cFDiT8EC8/2yuLM6dTWTzwxSbFpc7zuUKx2SHbR4PfQ=";
+    rev = "96d9e0b6e81330c61c954c6bc73a2302276fcda1";
+    hash = "sha256-EhkzSKf1t4MrGCN5oC1h0QJiY9w8VhMsa/jor4lEvD4=";
   };
 
   nativeBuildInputs = [ cmake ];
