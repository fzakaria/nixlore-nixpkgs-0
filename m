From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixosTests.scx: remove scx_central test - Not considered production-ready by upstream - Crashes shortly after being run
Date: Tue, 26 Aug 2025 16:05:58 +0000
Message-ID: <437169.patch.a00154fc9aaf@nixpkgs.nixlore.dev>
In-Reply-To: <437169@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169/commits/a00154fc9aafaa3bc7a15a335be3664cd9cf6ce1
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/scx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
index 11034d575633..d321314b4ef6 100644
--- a/nixos/tests/scx/default.nix
+++ b/nixos/tests/scx/default.nix
@@ -12,7 +12,6 @@
 
     specialisation = {
       bpfland.configuration.services.scx.scheduler = "scx_bpfland";
-      central.configuration.services.scx.scheduler = "scx_central";
       cosmos.configuration.services.scx.scheduler = "scx_cosmos";
       flash.configuration.services.scx.scheduler = "scx_flash";
       flatcg.configuration.services.scx.scheduler = "scx_flatcg";
@@ -29,7 +28,6 @@
   testScript = ''
     specialisation = [
       "bpfland",
-      "central",
       "cosmos",
       "flash",
       "flatcg",
