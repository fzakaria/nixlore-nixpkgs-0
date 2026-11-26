From: "zjywill" <5440748+zjywill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dimcode: enable structured attributes
Date: Thu, 26 Nov 2026 06:34:00 +0000
Message-ID: <593456.patch.b11f678434cd@nixpkgs.nixlore.dev>
In-Reply-To: <593456@nixpkgs.nixlore.dev>
References: <593456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593456/commits/b11f678434cddb69c294329e9a813194033fceed
X-GitHub-Login: zjywill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amp-Thread-ID: https://ampcode.com/threads/T-01a2166b-8ea7-76e2-8a78-bae74bc63acb
Assisted-by: Amp (GPT-6.2 Sol)
---
 pkgs/by-name/di/dimcode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/dimcode/package.nix b/pkgs/by-name/di/dimcode/package.nix
index bda35f9273dc..54ae1f40294a 100644
--- a/pkgs/by-name/di/dimcode/package.nix
+++ b/pkgs/by-name/di/dimcode/package.nix
@@ -13,6 +13,7 @@
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dimcode";
   version = "0.1.0-alpha.29";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "arcships";
