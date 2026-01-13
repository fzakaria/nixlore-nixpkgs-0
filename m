From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wheelwizard: 2.3.3 -> 2.3.5
Date: Tue, 13 Jan 2026 19:27:50 +0000
Message-ID: <479789.patch.cf86b7930219@nixpkgs.nixlore.dev>
In-Reply-To: <479789@nixpkgs.nixlore.dev>
References: <479789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479789/commits/cf86b7930219e2a0e52847c3bcd6b8ff88082921
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/wheelwizard/deps.json   | 5 +++++
 pkgs/by-name/wh/wheelwizard/package.nix | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/wheelwizard/deps.json b/pkgs/by-name/wh/wheelwizard/deps.json
index 54158417541b..a3bbbf600a84 100644
--- a/pkgs/by-name/wh/wheelwizard/deps.json
+++ b/pkgs/by-name/wh/wheelwizard/deps.json
@@ -294,6 +294,11 @@
     "version": "17.13.0",
     "hash": "sha256-sc2wvyV8cGm1FrNP2GGHEI584RCvRPu15erYCsgw5QY="
   },
+  {
+    "pname": "Microsoft.NETCore.App.Host.win-x64",
+    "version": "8.0.22",
+    "hash": "sha256-tIEeEnxdTcs8GJNLJx22MXO/80Hpohp1cjeyT8fKEOk="
+  },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
     "version": "17.13.0",
diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
index 8b7a0b441a16..cc4cf1b7f85e 100644
--- a/pkgs/by-name/wh/wheelwizard/package.nix
+++ b/pkgs/by-name/wh/wheelwizard/package.nix
@@ -14,13 +14,13 @@
 }:
 buildDotnetModule rec {
   pname = "wheelwizard";
-  version = "2.3.3";
+  version = "2.3.5";
 
   src = fetchFromGitHub {
     owner = "TeamWheelWizard";
     repo = "WheelWizard";
     tag = version;
-    hash = "sha256-DuEI6bmvNP6wRuZX9Do0FGDsu80ldy0SCefBk6gqT9s=";
+    hash = "sha256-VEoj0h+YTEPWmYz2jtFnLzcMbMNeSt8yTuOwbfNt9t0=";
   };
   postPatch = ''
     rm .config/dotnet-tools.json
