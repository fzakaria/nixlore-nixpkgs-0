From: "Aaron Honeycutt" <aaronhoneycutt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.system76-io: install thelio-io ko file
Date: Sun, 24 Aug 2025 17:00:36 +0000
Message-ID: <436521.patch.44104d0ffefa@nixpkgs.nixlore.dev>
In-Reply-To: <436521@nixpkgs.nixlore.dev>
References: <436521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436521/commits/44104d0ffefa5a3dcc6516f2f29918c874b7c6ae
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/system76-io/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
index 708eb6f80208..034281346c0d 100644
--- a/pkgs/os-specific/linux/system76-io/default.nix
+++ b/pkgs/os-specific/linux/system76-io/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     install -D system76-io.ko $out/lib/modules/${kernel.modDirVersion}/misc/system76-io.ko
+    install -D system76-thelio-io.ko $out/lib/modules/${kernel.modDirVersion}/misc/system76-thelio-io.ko
   '';
 
   meta = {
