From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt: modernize
Date: Thu, 20 Aug 2026 02:45:36 +0000
Message-ID: <554566.patch.f86dd3158cb8@nixpkgs.nixlore.dev>
In-Reply-To: <554566@nixpkgs.nixlore.dev>
References: <554566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554566/commits/f86dd3158cb842699347e32de3c0a631efc38004
X-GitHub-Login: ethancedwards8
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
