From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toast: 0.47.7 -> 0.48.0
Date: Mon, 06 Apr 2026 12:34:50 +0000
Message-ID: <507254.patch.3ba730069ff3@nixpkgs.nixlore.dev>
In-Reply-To: <507254@nixpkgs.nixlore.dev>
References: <507254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507254/commits/3ba730069ff3978233987be770ec1f009a10224e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toast/package.nix b/pkgs/by-name/to/toast/package.nix
index 78f26f610511..9a636960ce5b 100644
--- a/pkgs/by-name/to/toast/package.nix
+++ b/pkgs/by-name/to/toast/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "toast";
-  version = "0.47.7";
+  version = "0.48.0";
 
   src = fetchFromGitHub {
     owner = "stepchowfun";
     repo = "toast";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-vp70jv4F0VKd/OZHVRDcIJlKLwK9w+cV28lh0C7ESqg=";
+    sha256 = "sha256-bhKIJ1x4WQAPAMEyw12NmmDbnDYbucIz0U3/MdTfmP0=";
   };
 
-  cargoHash = "sha256-3sBb6etSicYvEOIuLARUxo21ulVQ5qVsz65lAtuG+B4=";
+  cargoHash = "sha256-zo+KTtCJkCjG9j/VgUcnTZfRyJLj0C3BvKRREAjyeb8=";
 
   checkFlags = [ "--skip=format::tests::code_str_display" ]; # fails
 
