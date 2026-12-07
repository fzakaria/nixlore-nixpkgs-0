From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: 1.9.0-Jumbo-1-unstable-2026-11-04 -> 1.9.0-Jumbo-1-unstable-2026-12-02
Date: Mon, 07 Dec 2026 07:34:12 +0000
Message-ID: <598644.patch.f3199def335c@nixpkgs.nixlore.dev>
In-Reply-To: <598644@nixpkgs.nixlore.dev>
References: <598644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598644/commits/f3199def335cf11adbb930a305ece7339d10ba77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index fa0bca9c44db..db933addb51d 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation {
   pname = "john";
-  version = "1.9.0-Jumbo-1-unstable-2026-11-04";
+  version = "1.9.0-Jumbo-1-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "openwall";
     repo = "john";
-    rev = "37bebbe4b6442c8dd3888e5848ef062c0783e9f3";
-    hash = "sha256-B+YWlq2j5O46mePsOB8Hr/WJT/PBc2Q18GG/GQ3uHuM=";
+    rev = "a83fc6f5a6a47293cb0eeb9d2ed15f66beafc5a3";
+    hash = "sha256-dCjI/lQaZKw7hybzCAJVKX6ZNlJkm8kQG8BJ8d6J6jU=";
   };
 
   patches = lib.optionals withOpenCL [
