From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ion: fix version
Date: Sun, 26 Jul 2026 00:05:33 +0000
Message-ID: <545799.patch.8958d89b52f8@nixpkgs.nixlore.dev>
In-Reply-To: <545799@nixpkgs.nixlore.dev>
References: <545799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545799/commits/8958d89b52f897d7bc1e793395b556974d0d834b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/541820

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/io/ion/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/ion/package.nix b/pkgs/by-name/io/ion/package.nix
index 4c8cf1564374..01e3dbf217cd 100644
--- a/pkgs/by-name/io/ion/package.nix
+++ b/pkgs/by-name/io/ion/package.nix
@@ -6,7 +6,9 @@
 
 rustPlatform.buildRustPackage {
   pname = "ion";
-  version = "unstable-2024-09-20";
+  version = "1.0.5-unstable-2024-09-20";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitLab {
     domain = "gitlab.redox-os.org";
