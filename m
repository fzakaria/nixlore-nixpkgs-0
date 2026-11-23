From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnictl: 1.13.3 -> 1.14.0
Date: Mon, 23 Nov 2026 21:43:04 +0000
Message-ID: <592286.patch.d5c275ae22e8@nixpkgs.nixlore.dev>
In-Reply-To: <592286@nixpkgs.nixlore.dev>
References: <592286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592286/commits/d5c275ae22e8cdf7644d23a881f23378a110f233
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnictl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omnictl/package.nix b/pkgs/by-name/om/omnictl/package.nix
index 0dcdbc4306cf..abe5bde6773b 100644
--- a/pkgs/by-name/om/omnictl/package.nix
+++ b/pkgs/by-name/om/omnictl/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module rec {
   pname = "omnictl";
-  version = "1.13.3";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "omni";
     rev = "v${version}";
-    hash = "sha256-k12lSyeWgAdV3mX2k940rka+6u6zWQDi2OZsLxdTfAY=";
+    hash = "sha256-U5Hnemtfxi8naufJkiArQu5M7VNDvDVhl3bsRErF+LI=";
   };
 
-  vendorHash = "sha256-asrwEH62Shfb8PrdpeKhMyeWfmMlkmORZwqfuWtuy/A=";
+  vendorHash = "sha256-8bNNbH2+R4gbrFIXrnEFCw4IrF1LONoh6pkBaFNynmU=";
 
   ldflags = [
     "-s"
