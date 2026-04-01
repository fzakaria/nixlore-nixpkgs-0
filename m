From: "Jules Tamagnan" <jtamagnan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] render-cli: 2.5.0 -> 2.15.1
Date: Wed, 01 Apr 2026 01:32:14 +0000
Message-ID: <505520.patch.bfe1339b122e@nixpkgs.nixlore.dev>
In-Reply-To: <505520@nixpkgs.nixlore.dev>
References: <505520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505520/commits/bfe1339b122ef4007399d6a032d0f6168835318a
X-GitHub-Login: jtamagnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/render-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/render-cli/package.nix b/pkgs/by-name/re/render-cli/package.nix
index 4a83a34d0664..d6696428f678 100644
--- a/pkgs/by-name/re/render-cli/package.nix
+++ b/pkgs/by-name/re/render-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "render-cli";
-  version = "2.5.0";
+  version = "2.15.1";
 
   src = fetchFromGitHub {
     owner = "render-oss";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-nOcgDTFngeO7xKB7e9oLtAGD/ZpQqw++CGjvJRu+PUI=";
+    hash = "sha256-a7yYSslRWa4d8TTAw128PukLBamqkpDr2oUUYBRgpCY=";
   };
 
-  vendorHash = "sha256-Kd4qbBwk4U/LIkfwQopMqN5DqKHN5BMCMYWSR+OSKN0=";
+  vendorHash = "sha256-K2RKcz5wAP0ZA5g5aDgSsEXKEEncFtO9qamgG3fW02Y=";
 
   # Tests require network access
   doCheck = false;
