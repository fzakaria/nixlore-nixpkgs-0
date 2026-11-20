From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bgpq4: 1.16 -> 1.17
Date: Fri, 20 Nov 2026 01:11:37 +0000
Message-ID: <590692.patch.8eab058ddaec@nixpkgs.nixlore.dev>
In-Reply-To: <590692@nixpkgs.nixlore.dev>
References: <590692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590692/commits/8eab058ddaec7b4efb094675bb782da54f60cc22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bg/bgpq4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bg/bgpq4/package.nix b/pkgs/by-name/bg/bgpq4/package.nix
index e420026ddb73..f190a325f441 100644
--- a/pkgs/by-name/bg/bgpq4/package.nix
+++ b/pkgs/by-name/bg/bgpq4/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bgpq4";
-  version = "1.16";
+  version = "1.17";
 
   src = fetchFromGitHub {
     owner = "bgp";
     repo = "bgpq4";
     tag = finalAttrs.version;
-    sha256 = "sha256-6pUwfySR7EWr53V0kj+cHXNFYoUZphhnbTs9TVrZzVk=";
+    sha256 = "sha256-Ji/MbO9BDuJ0R2svTttkaq5ITgfwpmP2fly4lzvJELw=";
   };
 
   nativeBuildInputs = [
