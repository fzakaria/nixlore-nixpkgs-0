From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gn: 0-unstable-2025-12-01 -> 0-unstable-2026-01-07
Date: Thu, 26 Feb 2026 20:37:38 +0000
Message-ID: <494479.patch.a1ef7ce8a89a@nixpkgs.nixlore.dev>
In-Reply-To: <494479@nixpkgs.nixlore.dev>
References: <494479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494479/commits/a1ef7ce8a89a409a3ed57470b434a32cbf810609
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index edfc0f2536e5..6dc3f07a3613 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -11,11 +11,11 @@
   version ?
     # This is a workaround for update-source-version to be able to update this
     let
-      _version = "0-unstable-2025-12-01";
+      _version = "0-unstable-2026-01-07";
     in
     _version,
-  rev ? "6e0b557db44b3c164094e57687d20ba036a80667",
-  hash ? "sha256-04h38X/hqWwMiAOVsVu4OUrt8N+S7yS/JXc5yvRGo1I=",
+  rev ? "5550ba0f4053c3cbb0bff3d60ded9d867b6fa371",
+  hash ? "sha256-SoXVnpCuNee80N4YdsTEHQd3jZNoHOwKVP6O8a67Ym0=",
 }:
 
 stdenv.mkDerivation {
