From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adif-multitool: 0.1.20 -> 0.1.22
Date: Fri, 29 May 2026 19:00:24 +0000
Message-ID: <525679.patch.08c56e4d4f52@nixpkgs.nixlore.dev>
In-Reply-To: <525679@nixpkgs.nixlore.dev>
References: <525679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525679/commits/08c56e4d4f520fb718fbeb7e09df74dd63b1cd52
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adif-multitool/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
index 0d080ee66a17..67e9f9ef4282 100644
--- a/pkgs/by-name/ad/adif-multitool/package.nix
+++ b/pkgs/by-name/ad/adif-multitool/package.nix
@@ -5,15 +5,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "adif-multitool";
-  version = "0.1.20";
+  version = "0.1.22";
 
-  vendorHash = "sha256-U9BpTDHjUZicMjKeyxyM/eOxJeAY2DMQMHOEMiCeN/U=";
+  vendorHash = "sha256-Fin0DUvpNPqKXpbDVekvWZYghJIpMLY9IRr2wdbZczc=";
+
+  proxyVendor = true;
 
   src = fetchFromGitHub {
     owner = "flwyd";
     repo = "adif-multitool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qeAH8UTyEZn8As3wTjluONpjeT/5l9zicN5+8uwnbLo=";
+    hash = "sha256-UYnm4S4DP0c2ZkPkPScUHXdKiAz6JY9Lzdu4mAO49Dc=";
   };
 
   meta = {
