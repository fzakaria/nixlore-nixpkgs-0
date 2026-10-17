From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitm-cache: enable structuredAttrs
Date: Sat, 17 Oct 2026 01:47:51 +0000
Message-ID: <575077.patch.df1376d64e43@nixpkgs.nixlore.dev>
In-Reply-To: <575077@nixpkgs.nixlore.dev>
References: <575077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575077/commits/df1376d64e43280c3420d6de5940bf986abdc59e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitm-cache/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/mitm-cache/package.nix b/pkgs/by-name/mi/mitm-cache/package.nix
index 5b26727097da..a8e44a5636b6 100644
--- a/pkgs/by-name/mi/mitm-cache/package.nix
+++ b/pkgs/by-name/mi/mitm-cache/package.nix
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mitm-cache";
   version = "0.1.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "chayleaf";
     repo = "mitm-cache";
