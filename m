From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fittrackee: 0.10.3 -> 0.11.0
Date: Mon, 28 Jul 2025 18:16:01 +0000
Message-ID: <429153.patch.0919cd83690b@nixpkgs.nixlore.dev>
In-Reply-To: <429153@nixpkgs.nixlore.dev>
References: <429153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429153/commits/0919cd83690bbb83447bb721d348b8d330ae9386
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/SamR1/FitTrackee/releases/tag/v0.11.0
---
 pkgs/by-name/fi/fittrackee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index 3df0783767f1..481f5c4eba34 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -8,14 +8,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "fittrackee";
-  version = "0.10.3";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SamR1";
     repo = "FitTrackee";
     tag = "v${version}";
-    hash = "sha256-rJ3/JtbzYwsMRk5OZKczr/BDwfDU4NH48JdYWC5/fNk=";
+    hash = "sha256-4pB4MiG55bVN5AuCvBz6N+U7beYOnwGb2YIUMxjJdas=";
   };
 
   build-system = [
