From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] gridix: 4.1.0
Date: Sat, 28 Mar 2026 00:28:47 +0000
Message-ID: <504260.patch.c3585ce4343f@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/c3585ce4343fb34d4e6a15f12219d8b2ad66b346
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 6135c17323fb..090d6897a13f 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VyEcRdnTF127uANHUqLGuo7H6nu3pKhg7XfaNNvJlJU=";
+    hash = "sha256-9Kk7Y1KpGJzqm8BKxN+6gsQv8NU1b0PRLpFVgc0v94c=";
   };
 
-  cargoHash = "sha256-X7zputQhs/Tdke3uYXwGPAlqDW7kbGUOq62gouJTZ/4=";
+  cargoHash = "sha256-8xTKLjkzhtWvNT4JG//sVU0fCxNJS1yUjdZrq889X5Y=";
 
   nativeBuildInputs = [
     pkg-config
