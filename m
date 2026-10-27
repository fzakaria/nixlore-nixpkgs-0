From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicacy: 3.2.5 -> 3.3.0
Date: Tue, 27 Oct 2026 06:55:26 +0000
Message-ID: <579564.patch.f5835f7ab728@nixpkgs.nixlore.dev>
In-Reply-To: <579564@nixpkgs.nixlore.dev>
References: <579564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579564/commits/f5835f7ab72822abd11caf13d64962b121f35cc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicacy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/duplicacy/package.nix b/pkgs/by-name/du/duplicacy/package.nix
index 93999252591d..34a7f1e5b62f 100644
--- a/pkgs/by-name/du/duplicacy/package.nix
+++ b/pkgs/by-name/du/duplicacy/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "duplicacy";
-  version = "3.2.5";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "gilbertchen";
     repo = "duplicacy";
     rev = "v${version}";
-    hash = "sha256-PS1vN5XkyihiiahIdzJmzdr1yyJMkzCpVbXgbZL2jHE=";
+    hash = "sha256-Alx82nweg9UrOoZfJv/YODKhr6PweLTw0ATL1koOIQs=";
   };
 
-  vendorHash = "sha256-4M/V4vP9XwHBkZ6UwsAxZ81YAzP4inuNC5yI+5ygQsA=";
+  vendorHash = "sha256-PxzwISwBGUte4cyCMxmL1K0iuHvutC51uBo2PX91kWA=";
 
   doCheck = false;
 
