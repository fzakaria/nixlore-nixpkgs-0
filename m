From: "Kilian Koeltzsch" <kilian.koeltzsch@wandelbots.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.18.3 -> 1.18.4
Date: Tue, 26 May 2026 18:14:27 +0000
Message-ID: <524531.patch.f5a0531174cd@nixpkgs.nixlore.dev>
In-Reply-To: <524531@nixpkgs.nixlore.dev>
References: <524531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524531/commits/f5a0531174cdf7b1d3f1c8cc338d5522f71079b8
X-GitHub-Login: kiliankoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index 8760b4204aaa..8b380d6e2aa2 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -28,13 +28,13 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.18.3";
+  version = "1.18.4";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-1grYW3UrQsw94xFyKj+n8styihRdW/+aW2Q5lq9b3Bg=";
+    hash = "sha256-b8fXjjsPAN8KI0jxshGJGJSLcRTG5x8bBwlZjxKOdP0=";
   };
 
   npmDepsHash = "sha256-+qsHvytwAIbbNYpgNT6I7lekpxY0mUWcWGA9dT6rbtc=";
