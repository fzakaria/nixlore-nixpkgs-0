From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flawfinder: 2.0.19 -> 2.0.20
Date: Tue, 19 May 2026 20:52:48 +0000
Message-ID: <522065.patch.3e0254d39736@nixpkgs.nixlore.dev>
In-Reply-To: <522065@nixpkgs.nixlore.dev>
References: <522065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522065/commits/3e0254d3973635186ef9d53d31f203f3ab881f4b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flawfinder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flawfinder/package.nix b/pkgs/by-name/fl/flawfinder/package.nix
index ff2863fcca03..dfbf11197fce 100644
--- a/pkgs/by-name/fl/flawfinder/package.nix
+++ b/pkgs/by-name/fl/flawfinder/package.nix
@@ -6,12 +6,12 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "flawfinder";
-  version = "2.0.19";
+  version = "2.0.20";
   pyproject = true;
 
   src = fetchurl {
     url = "https://dwheeler.com/flawfinder/flawfinder-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-/lUJgdNwq/oKKWcTRswLA4Ipqb2QsjnqsPAfEiEt9hg=";
+    sha256 = "sha256-nXMqTg/vHNTq7v1KAJPxg8WYH2yENxHOrmpjQZQEmWs=";
   };
 
   build-system = with python3.pkgs; [
