From: "Lu Wang" <rebmit@rebmit.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cinny-unwrapped: add comment to remind updating cinny-desktop
Date: Sat, 21 Feb 2026 12:02:03 +0000
Message-ID: <492738.patch.f782832984ce@nixpkgs.nixlore.dev>
In-Reply-To: <492738@nixpkgs.nixlore.dev>
References: <492738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492738/commits/f782832984ceec2a2742a4896e578fa916fced29
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinny-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
index 3319d5d2d75d..163c956813b7 100644
--- a/pkgs/by-name/ci/cinny-unwrapped/package.nix
+++ b/pkgs/by-name/ci/cinny-unwrapped/package.nix
@@ -14,6 +14,7 @@
 
 buildNpmPackage rec {
   pname = "cinny-unwrapped";
+  # Remember to update cinny-desktop when bumping this version.
   version = "4.10.5";
 
   src = fetchFromGitHub {
