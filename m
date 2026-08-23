From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] basalt: modernize
Date: Sun, 23 Aug 2026 03:13:20 +0000
Message-ID: <555599.patch.260be0b673d1@nixpkgs.nixlore.dev>
In-Reply-To: <555599@nixpkgs.nixlore.dev>
References: <555599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555599/commits/260be0b673d1ca72044b1d392ce19ffde94df9b7
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ba/basalt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/basalt/package.nix b/pkgs/by-name/ba/basalt/package.nix
index 83376e2f7c0f..ea37b1da1101 100644
--- a/pkgs/by-name/ba/basalt/package.nix
+++ b/pkgs/by-name/ba/basalt/package.nix
@@ -9,6 +9,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "basalt";
   version = "0.12.7";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "erikjuhani";
     repo = "basalt";
