From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seclists: 2026.1 -> 2026.2
Date: Tue, 27 Oct 2026 08:58:34 +0000
Message-ID: <579588.patch.8b2b328c8271@nixpkgs.nixlore.dev>
In-Reply-To: <579588@nixpkgs.nixlore.dev>
References: <579588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579588/commits/8b2b328c8271b53cd45d219805e138455820b7b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seclists/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seclists/package.nix b/pkgs/by-name/se/seclists/package.nix
index 8d1907d70676..b6ad5e063342 100644
--- a/pkgs/by-name/se/seclists/package.nix
+++ b/pkgs/by-name/se/seclists/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "seclists";
-  version = "2026.1";
+  version = "2026.2";
 
   src = fetchFromGitHub {
     owner = "danielmiessler";
     repo = "SecLists";
-    rev = "2026.1";
-    hash = "sha256-S1C+/gX3mvCC9OVxzCO6PrzbvxCz5mTWEXrBqzSuKps=";
+    rev = "2026.2";
+    hash = "sha256-nZD89CcYwyAHvRuajljz+kMGS3AEmd/ymKk3kKkNlf8=";
   };
 
   installPhase = ''
