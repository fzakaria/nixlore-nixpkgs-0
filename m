From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] npins: 0.4.0 -> 0.4.1
Date: Thu, 21 May 2026 12:49:31 +0000
Message-ID: <522644.patch.bf490ae938d7@nixpkgs.nixlore.dev>
In-Reply-To: <522644@nixpkgs.nixlore.dev>
References: <522644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522644/commits/bf490ae938d7858e9384305f82dddeed1fcccb79
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npins/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index 0d04604c35cf..50fa556c5f96 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -17,22 +17,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "npins";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "andir";
     repo = "npins";
     tag = finalAttrs.version;
-    sha256 = "sha256-ksOXi7u4bpHyWNHwkUR62fdwKowPW5GqBS7MA7Apwh4=";
+    sha256 = "sha256-XzJaDf5tlrYGTMJ+eS9hH9l79S4JA8h2KfbvKHF14xY=";
   };
 
-  cargoHash = "sha256-A93cFkBt+gHCuLAE7Zk8DRmsGoMwJkqtgHZd4lbpFs0=";
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "clap"
-    "crossterm"
-    "env_logger"
-  ];
+  cargoHash = "sha256-Fiku3UULsm6HL1skjJA/UiW9VRFRWbnXULQFBiVDCJ0=";
 
   nativeBuildInputs = [ makeWrapper ];
 
