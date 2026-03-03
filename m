From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chameleon-cli: 2.1.0-unstable-2026-02-19 -> 2.1.0-unstable-2026-02-24
Date: Tue, 03 Mar 2026 22:57:53 +0000
Message-ID: <496377.patch.e5ff8f5f3c21@nixpkgs.nixlore.dev>
In-Reply-To: <496377@nixpkgs.nixlore.dev>
References: <496377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496377/commits/e5ff8f5f3c21dc4a47c4c00375a7d06fe3df2da0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chameleon-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chameleon-cli/package.nix b/pkgs/by-name/ch/chameleon-cli/package.nix
index 5b0064a70f31..36958ccd2c96 100644
--- a/pkgs/by-name/ch/chameleon-cli/package.nix
+++ b/pkgs/by-name/ch/chameleon-cli/package.nix
@@ -23,14 +23,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chameleon-cli";
-  version = "2.1.0-unstable-2026-02-19";
+  version = "2.1.0-unstable-2026-02-24";
 
   src = fetchFromGitHub {
     owner = "RfidResearchGroup";
     repo = "ChameleonUltra";
-    rev = "7f71201e16a84a32d3056e8dfe0f0361d70e9458";
+    rev = "7846bca44bccdaff0dc77484c6c28f757a87cc65";
     rootDir = "software";
-    hash = "sha256-Dr5rFFAkdQ1Wwyp221OxTtF5pLDQze6/RpVNYOAqQ6I=";
+    hash = "sha256-K49HCbEGvB/+tRC/zuyuz0QJFxvR/tsdOci12XcJeow=";
   };
 
   postPatch = ''
