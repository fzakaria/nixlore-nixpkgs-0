From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aegisub: 3.5.0 -> 3.5.1
Date: Sun, 18 Oct 2026 00:49:56 +0000
Message-ID: <575452.patch.e184dba4cc74@nixpkgs.nixlore.dev>
In-Reply-To: <575452@nixpkgs.nixlore.dev>
References: <575452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575452/commits/e184dba4cc7464e2fa033a28252225ea433b3a36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aegisub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index 825bb3107630..8898c3aacc63 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -45,13 +45,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aegisub";
-  version = "3.5.0";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "TypesettingTools";
     repo = "aegisub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Oonk/aDBB6clWeqxNcUtc923dv9eUY5uQyLsWwwVPDw=";
+    hash = "sha256-3tL5TZpuxCzpoYlyWujvpryUspBq6piZsl4lSzu76kQ=";
   };
 
   nativeBuildInputs = [
