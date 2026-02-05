From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] dhcpdump: 2.01 -> 2.02
Date: Thu, 05 Feb 2026 16:51:50 +0000
Message-ID: <487343.patch.39189f5066dd@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/39189f5066dddf04f02c84e9dbdeb02e63cd4318
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dhcpdump-org/dhcpdump/compare/v2.01...v2.02

Changelog: https://github.com/dhcpdump-org/dhcpdump/releases/tag/v2.02
---
 pkgs/by-name/dh/dhcpdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dh/dhcpdump/package.nix b/pkgs/by-name/dh/dhcpdump/package.nix
index 89040a9dfe1e..bb05cd1c1a08 100644
--- a/pkgs/by-name/dh/dhcpdump/package.nix
+++ b/pkgs/by-name/dh/dhcpdump/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dhcpdump";
-  version = "2.01";
+  version = "2.02";
 
   src = fetchFromGitHub {
     owner = "dhcpdump-org";
     repo = "dhcpdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M65Ho/WgWJI6LQOvCM5lfTFcBqSh22oNiK3mWoQLKEM=";
+    hash = "sha256-3kss5cS/XA8/h6cej8XzNQErVoFzq1XQvSPFNKP84AM=";
   };
 
   strictDeps = true;
