From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] odp-dpdk: add stepbrodb to maintainers
Date: Thu, 15 Oct 2026 11:19:40 +0000
Message-ID: <574413.patch.71b8bc4ecfe5@nixpkgs.nixlore.dev>
In-Reply-To: <574413@nixpkgs.nixlore.dev>
References: <574413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574413/commits/71b8bc4ecfe59c92cc6ad51e3169b5748ca47eee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58d658e120821f5585bfbd7078a1509511a6c3d4)
---
 pkgs/by-name/od/odp-dpdk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/od/odp-dpdk/package.nix b/pkgs/by-name/od/odp-dpdk/package.nix
index 570379c74804..28b021e77535 100644
--- a/pkgs/by-name/od/odp-dpdk/package.nix
+++ b/pkgs/by-name/od/odp-dpdk/package.nix
@@ -67,6 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.opendataplane.org";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.abuibrahim ];
+    maintainers = with lib.maintainers; [
+      abuibrahim
+      stepbrobd
+    ];
   };
 })
