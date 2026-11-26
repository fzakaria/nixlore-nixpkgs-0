From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] openscad-unstable: enable strictDeps, __structuredAttrs
Date: Thu, 26 Nov 2026 19:48:21 +0000
Message-ID: <593792.patch.deee1f8a064d@nixpkgs.nixlore.dev>
In-Reply-To: <593792@nixpkgs.nixlore.dev>
References: <593792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593792/commits/deee1f8a064d9a5ec02bef689a0ae8687a747fe3
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 4fc236471740..3aa56cc7c373 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -59,6 +59,10 @@ clangStdenv.mkDerivation rec {
   pname = "openscad-unstable";
   unstable_date = "2026-11-25";
   version = "2026.11-RC1-unstable-${unstable_date}";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "openscad";
     repo = "openscad";
