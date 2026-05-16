From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch: enable strictDeps, structuredAttrs
Date: Sat, 16 May 2026 08:15:35 +0000
Message-ID: <520751.patch.0c462983fb70@nixpkgs.nixlore.dev>
In-Reply-To: <520751@nixpkgs.nixlore.dev>
References: <520751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520751/commits/0c462983fb705568b75b253a0f98ef348bab5296
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fa/fastfetch/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index db3f089e7cfb..3aacbea8b007 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -65,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fastfetch";
   version = "2.63.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "fastfetch-cli";
     repo = "fastfetch";
