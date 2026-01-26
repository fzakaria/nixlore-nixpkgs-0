From: "Marius Knaust" <mariusknaust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nitrotpm-tools: add mariusknaust as a maintainer
Date: Mon, 26 Jan 2026 13:09:55 +0000
Message-ID: <484004.patch.3c9559695049@nixpkgs.nixlore.dev>
In-Reply-To: <484004@nixpkgs.nixlore.dev>
References: <484004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484004/commits/3c9559695049f81c1fa00819d9d010c44bdc7185
X-GitHub-Login: mariusknaust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrotpm-tools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nitrotpm-tools/package.nix b/pkgs/by-name/ni/nitrotpm-tools/package.nix
index 2ac90fe24fd0..64f9ce8f15b9 100644
--- a/pkgs/by-name/ni/nitrotpm-tools/package.nix
+++ b/pkgs/by-name/ni/nitrotpm-tools/package.nix
@@ -41,7 +41,10 @@ rustPlatform.buildRustPackage rec {
     '';
     homepage = "https://github.com/aws/NitroTPM-Tools";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ arianvp ];
+    maintainers = with lib.maintainers; [
+      arianvp
+      mariusknaust
+    ];
     platforms = lib.platforms.linux;
   };
 }
