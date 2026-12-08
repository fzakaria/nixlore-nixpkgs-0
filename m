From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re2: 2025-11-05 -> 2026-12-08
Date: Tue, 08 Dec 2026 05:29:43 +0000
Message-ID: <599070.patch.4b2b371a28ca@nixpkgs.nixlore.dev>
In-Reply-To: <599070@nixpkgs.nixlore.dev>
References: <599070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599070/commits/4b2b371a28ca20c85fb327784b0dd6643c65dd53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/re2/package.nix b/pkgs/by-name/re/re2/package.nix
index 06bc5bd10c12..b507d31bb482 100644
--- a/pkgs/by-name/re/re2/package.nix
+++ b/pkgs/by-name/re/re2/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "re2";
-  version = "2025-11-05";
+  version = "2026-12-08";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "re2";
     tag = finalAttrs.version;
-    hash = "sha256-0J1HVk+eR7VN0ymucW9dNlT36j16XIfCzcs1EVyEIEU=";
+    hash = "sha256-Tuvh+nslBPM40lTozwyCaqgbb7lNCwgEsMfspcF1a6w=";
   };
 
   outputs = [
