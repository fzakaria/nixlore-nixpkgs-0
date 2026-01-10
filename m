From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-firmware: 20251125-unstable-2025-12-18 -> 20260110
Date: Sat, 10 Jan 2026 20:33:21 +0000
Message-ID: <478806.patch.65203ad57cd4@nixpkgs.nixlore.dev>
In-Reply-To: <478806@nixpkgs.nixlore.dev>
References: <478806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478806/commits/65203ad57cd484f543c66702819cd2475a3942e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe1469983014d76c8c8faa4cc720d947ec70fe68)
---
 pkgs/by-name/li/linux-firmware/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index a95b8ada1e35..1b5cbb5f71a6 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -20,15 +20,15 @@ let
     fi
   '';
 in
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
-  version = "20251125-unstable-2025-12-18";
+  version = "20260110";
 
   src = fetchFromGitLab {
     owner = "kernel-firmware";
     repo = "linux-firmware";
-    rev = "881c549a82203abd9a88870ba27f3e8ce754b2c4";
-    hash = "sha256-ziKzNbP8pqwFilzQb227FtVMqaUGDcbZ57tc9mAMSxs=";
+    tag = version;
+    hash = "sha256-zL2ck91IBjBw/10YirxfoScEjbvEXVBR7bpLzuF3kDc=";
   };
 
   postUnpack = ''
