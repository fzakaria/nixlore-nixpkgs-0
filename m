From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnictl: 1.14.0 -> 1.14.1
Date: Thu, 03 Dec 2026 19:19:57 +0000
Message-ID: <597175.patch.9f48540bc40f@nixpkgs.nixlore.dev>
In-Reply-To: <597175@nixpkgs.nixlore.dev>
References: <597175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597175/commits/9f48540bc40fb6214ebd214128e6d138ce400388
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnictl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omnictl/package.nix b/pkgs/by-name/om/omnictl/package.nix
index abe5bde6773b..125ae3691636 100644
--- a/pkgs/by-name/om/omnictl/package.nix
+++ b/pkgs/by-name/om/omnictl/package.nix
@@ -8,13 +8,13 @@
 
 buildGo127Module rec {
   pname = "omnictl";
-  version = "1.14.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "omni";
     rev = "v${version}";
-    hash = "sha256-U5Hnemtfxi8naufJkiArQu5M7VNDvDVhl3bsRErF+LI=";
+    hash = "sha256-VujlbmaH6jb3YzrD6jPDOxgWRj4Bl82t0eoEdRpMQ4w=";
   };
 
   vendorHash = "sha256-8bNNbH2+R4gbrFIXrnEFCw4IrF1LONoh6pkBaFNynmU=";
