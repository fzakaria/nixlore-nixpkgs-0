From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enc: 1.1.5 -> 1.2.0
Date: Mon, 07 Dec 2026 07:52:53 +0000
Message-ID: <598647.patch.375ba8dde3fe@nixpkgs.nixlore.dev>
In-Reply-To: <598647@nixpkgs.nixlore.dev>
References: <598647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598647/commits/375ba8dde3fea2cbf81d2519af76f04192212680
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/enc/package.nix b/pkgs/by-name/en/enc/package.nix
index 8cfaa8421b8d..70b182ebaa75 100644
--- a/pkgs/by-name/en/enc/package.nix
+++ b/pkgs/by-name/en/enc/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "enc";
-  version = "1.1.5";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "life4";
     repo = "enc";
     rev = finalAttrs.version;
-    hash = "sha256-VBtjULav6ks2BYMVnUmOn/bAvonGDPia0eO7pJ1P5+Q=";
+    hash = "sha256-lH+N2A9BYb0d4fMAEwt9NusC6e87VoHYGCgHsWDOAbg=";
   };
 
-  vendorHash = "sha256-u9PAYb51NZ4C1TqjwgzfSdcfAUrEcNfvwqjnZpyqB9I=";
+  vendorHash = "sha256-/6G04nHVfshIoQUZigx16BxDfhnZqWus1IoRg6YQC+g=";
 
   nativeBuildInputs = [ installShellFiles ];
 
