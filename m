From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosu: 1.17 -> 1.18
Date: Fri, 05 Sep 2025 01:54:13 +0000
Message-ID: <440297.patch.6c0a3731ce89@nixpkgs.nixlore.dev>
In-Reply-To: <440297@nixpkgs.nixlore.dev>
References: <440297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440297/commits/6c0a3731ce89889a74606d00bd7b8b9075871031
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gosu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gosu/package.nix b/pkgs/by-name/go/gosu/package.nix
index d2213d926c5e..6480671deefb 100644
--- a/pkgs/by-name/go/gosu/package.nix
+++ b/pkgs/by-name/go/gosu/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "gosu";
-  version = "1.17";
+  version = "1.18";
 
   src = fetchFromGitHub {
     owner = "tianon";
     repo = "gosu";
     rev = version;
-    hash = "sha256-ziviUXqCpCGECewyZNLDKSjnpmz/3i5DKrIKZlLwl4o=";
+    hash = "sha256-2zoP9B2JQLWMXc6Qrv6PD8+mGXvgDXNamAWaWRoJZMo=";
   };
 
-  vendorHash = "sha256-fygLYSO0kpMFJd6WQp/uLYkELkyaOPZ9V8BrJcIcMuU=";
+  vendorHash = "sha256-/Q9h3uwnna9YDqNv8+2VOMaCbvsf9r7CvPrWwv5DvLE=";
 
   ldflags = [
     "-d"
