From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] element-desktop: 1.11.111 -> 1.11.112
Date: Tue, 16 Sep 2025 16:09:58 +0000
Message-ID: <443488.patch.3a065135a851@nixpkgs.nixlore.dev>
In-Reply-To: <443488@nixpkgs.nixlore.dev>
References: <443488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443488/commits/3a065135a8517d5130c299ba4b0b1d113872dcc0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-desktop/releases/tag/v1.11.112
Full changelog: https://github.com/element-hq/element-desktop/compare/v1.11.111...v1.11.112

Fix CVE-2025-59161 / GHSA-m6c8-98f4-75rr

(cherry picked from commit c19a4e637921f34260a78f45a26e376ba432868f)
---
 pkgs/by-name/el/element-desktop/element-desktop-pin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index 5b5d3cf370f4..38563cd82576 100644
--- a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.11.111";
+  "version" = "1.11.112";
   "hashes" = {
-    "desktopSrcHash" = "sha256-QRnMHlq/gBoptJ/0iBdKUXbnR/oLVeA+ybF/0YFVBlo=";
+    "desktopSrcHash" = "sha256-L4/2VwPHBusVTCi8DzxmAUbvW0p1d/ffbz9ZwUmgzEo=";
     "desktopYarnHash" = "sha256-U+MuOe0N29AFrLCi7Xa9bDW70SmhQqqtjim+x7QAiJg=";
   };
 }
