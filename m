From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dix: modernize
Date: Sat, 16 May 2026 07:50:02 +0000
Message-ID: <520744.patch.b9376edbcd63@nixpkgs.nixlore.dev>
In-Reply-To: <520744@nixpkgs.nixlore.dev>
References: <520744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520744/commits/b9376edbcd63da2ddf2544cb317595f41f25cfcb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

structuredAttrs = true;

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/di/dix/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/dix/package.nix b/pkgs/by-name/di/dix/package.nix
index 7893caee541a..5a53d877eb8b 100644
--- a/pkgs/by-name/di/dix/package.nix
+++ b/pkgs/by-name/di/dix/package.nix
@@ -9,6 +9,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dix";
   version = "1.4.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "faukah";
     repo = "dix";
