From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resvg: enable structuredAttrs
Date: Wed, 25 Nov 2026 21:23:43 +0000
Message-ID: <593290.patch.ac47106f413e@nixpkgs.nixlore.dev>
In-Reply-To: <593290@nixpkgs.nixlore.dev>
References: <593290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593290/commits/ac47106f413e6337f4a20d75e0e24ee6a1e69496
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resvg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/resvg/package.nix b/pkgs/by-name/re/resvg/package.nix
index 44a58576fa0f..9f7ab6c08086 100644
--- a/pkgs/by-name/re/resvg/package.nix
+++ b/pkgs/by-name/re/resvg/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "resvg";
   version = "0.50.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "linebender";
     repo = "resvg";
