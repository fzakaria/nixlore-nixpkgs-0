From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meetingbar: 4.11.6 -> 5.0.0
Date: Tue, 11 Aug 2026 14:50:19 +0000
Message-ID: <551520.patch.37e9a5d7d47e@nixpkgs.nixlore.dev>
In-Reply-To: <551520@nixpkgs.nixlore.dev>
References: <551520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551520/commits/37e9a5d7d47e99de3d824329a8b0538f81b9abd7
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds `__structuredAtttrs` and `strictDeps` attributes.
---
 pkgs/by-name/me/meetingbar/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meetingbar/package.nix b/pkgs/by-name/me/meetingbar/package.nix
index c8b656d24b24..51c49e5dbbda 100644
--- a/pkgs/by-name/me/meetingbar/package.nix
+++ b/pkgs/by-name/me/meetingbar/package.nix
@@ -8,11 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "meetingbar";
-  version = "4.11.6";
+  version = "5.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/leits/MeetingBar/releases/download/v${finalAttrs.version}/MeetingBar.dmg";
-    hash = "sha256-TxmvSW1P9EubDuAr4CvHYgfz42Wn+ed8chmgjGB4ONc=";
+    hash = "sha256-qxBQjxW/S2xeUgpE5xdX3oOgsCv+iE3jXoMRROMMRUU=";
   };
 
   sourceRoot = ".";
