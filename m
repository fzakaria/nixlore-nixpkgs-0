From: "Leon Klingele" <git@leonklingele.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go_latest: 1.26 -> 1.27
Date: Wed, 19 Aug 2026 17:00:11 +0000
Message-ID: <554374.patch.a3117e433158@nixpkgs.nixlore.dev>
In-Reply-To: <554374@nixpkgs.nixlore.dev>
References: <554374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554374/commits/a3117e4331589e8b12949f78276a009d92c5b3e6
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27adc7d04487..b3004334b474 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6871,8 +6871,8 @@ with pkgs;
   go = go_1_26;
   buildGoModule = buildGo126Module;
 
-  go_latest = go_1_26;
-  buildGoLatestModule = buildGo126Module;
+  go_latest = go_1_27;
+  buildGoLatestModule = buildGo127Module;
 
   go_1_25 = callPackage ../development/compilers/go/1.25.nix { };
   buildGo125Module = callPackage ../build-support/go/module.nix {
