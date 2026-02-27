From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/fwupd: drop FWUPD_VERBOSE again
Date: Fri, 27 Feb 2026 22:00:49 +0000
Message-ID: <494991.patch.d7fc07c54fcc@nixpkgs.nixlore.dev>
In-Reply-To: <494991@nixpkgs.nixlore.dev>
References: <494991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494991/commits/d7fc07c54fcc433209a43aaeed2841e5e7b6bfc8
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installed-tests/fwupd.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/installed-tests/fwupd.nix b/nixos/tests/installed-tests/fwupd.nix
index a40ca0df084c..91853bdd2f05 100644
--- a/nixos/tests/installed-tests/fwupd.nix
+++ b/nixos/tests/installed-tests/fwupd.nix
@@ -7,9 +7,6 @@ makeInstalledTest {
   testRunnerFlags = [ "--timeout=1200" ];
 
   testConfig = {
-    # for easier debugging
-    systemd.globalEnvironment.FWUPD_VERBOSE = "1";
-
     services.fwupd = {
       enable = true;
       daemonSettings.TestDevices = true;
