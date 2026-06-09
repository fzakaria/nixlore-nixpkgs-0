From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openocd-adi: 0.12.0-1.3.1-1 -> 0.12.0-1.3.1-2
Date: Tue, 09 Jun 2026 13:40:29 +0000
Message-ID: <529942.patch.5e0c3a209311@nixpkgs.nixlore.dev>
In-Reply-To: <529942@nixpkgs.nixlore.dev>
References: <529942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529942/commits/5e0c3a209311403b3d7e58d1949786d2f679a371
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openocd-adi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openocd-adi/package.nix b/pkgs/by-name/op/openocd-adi/package.nix
index 018d9552e39c..76704cf17408 100644
--- a/pkgs/by-name/op/openocd-adi/package.nix
+++ b/pkgs/by-name/op/openocd-adi/package.nix
@@ -7,12 +7,12 @@
 
 openocd.overrideAttrs (old: {
   pname = "openocd-adi";
-  version = "0.12.0-1.3.1-1";
+  version = "0.12.0-1.3.1-2";
   src = fetchFromGitHub {
     owner = "analogdevicesinc";
     repo = "openocd";
-    tag = "0.12.0-1.3.1-1";
-    hash = "sha256-e25mAxUmbF/hZC+aWRMt9HdwKY0FClNrZXwP3888Z9A=";
+    tag = "0.12.0-1.3.1-2";
+    hash = "sha256-MqpVZN6+kcu1bspwcCDOnydQ5tC+MtO4D35KmQFRm1o=";
     # openocd disables the vendored libraries that use submodules and replaces them with nix versions.
     # this works out as one of the submodule sources seems to be flakey.
     fetchSubmodules = false;
