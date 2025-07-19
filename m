From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamtinkerlaunch: 12.12-unstable-2025-06-02 -> 12.12-unstable-2025-07-14
Date: Sat, 19 Jul 2025 10:20:04 +0000
Message-ID: <426623.patch.af9a55cacfcd@nixpkgs.nixlore.dev>
In-Reply-To: <426623@nixpkgs.nixlore.dev>
References: <426623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426623/commits/af9a55cacfcd2ecfa0b6fa201bbe4d44125d612c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamtinkerlaunch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index de45aa586e88..1eb594dcbe2b 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -20,13 +20,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "steamtinkerlaunch";
-  version = "12.12-unstable-2025-06-02";
+  version = "12.12-unstable-2025-07-14";
 
   src = fetchFromGitHub {
     owner = "sonic2kk";
     repo = "steamtinkerlaunch";
-    rev = "32bf79010dd2eb981ad5022c5b79fb65d2324d8a";
-    hash = "sha256-iWGbUI56e7uoTtAlykvkDCnS61WsRExfTDIIS85x5pQ=";
+    rev = "8550ab26a712b7f5f6d0947070181446b9de61fd";
+    hash = "sha256-mCcxdm8odHvTt4aP58RHY6NkaUMmMbQesUtY6dvIvOc=";
   };
 
   passthru.updateScript = unstableGitUpdater {
