From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crengine-ng: 0.9.12 -> 0.9.13
Date: Tue, 04 Nov 2025 00:36:44 +0000
Message-ID: <458293.patch.889c9e7a2e64@nixpkgs.nixlore.dev>
In-Reply-To: <458293@nixpkgs.nixlore.dev>
References: <458293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458293/commits/889c9e7a2e64ff3df8770a02194d082f263d45fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crengine-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crengine-ng/package.nix b/pkgs/by-name/cr/crengine-ng/package.nix
index 13746edacd89..d2f785ddf280 100644
--- a/pkgs/by-name/cr/crengine-ng/package.nix
+++ b/pkgs/by-name/cr/crengine-ng/package.nix
@@ -17,13 +17,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "crengine-ng";
-  version = "0.9.12";
+  version = "0.9.13";
 
   src = fetchFromGitLab {
     owner = "coolreader-ng";
     repo = "crengine-ng";
     tag = finalAttrs.version;
-    hash = "sha256-sNExFNnUKfl+4VCWeqK/Pt2Qy6DtYn7GYnwz5hHkjZw=";
+    hash = "sha256-0/exAqEs//tUlGpiBqeKkZ4LJeY7u0W4j4V9G5lL5cg=";
   };
 
   nativeBuildInputs = [
