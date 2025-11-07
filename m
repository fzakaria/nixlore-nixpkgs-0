From: "Alexander Kjeldaas" <alexander.kjeldaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 1.0.35 -> 1.0.44
Date: Fri, 07 Nov 2025 22:25:51 +0000
Message-ID: <459591.patch.b1ffbe6137eb@nixpkgs.nixlore.dev>
In-Reply-To: <459591@nixpkgs.nixlore.dev>
References: <459591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459591/commits/b1ffbe6137eb7d67c986312e7b3da64c3dd71224
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/hashes.json | 2 +-
 pkgs/by-name/op/opencode/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/hashes.json b/pkgs/by-name/op/opencode/hashes.json
index ad76e9e5ed76..b3ed4554cbc7 100644
--- a/pkgs/by-name/op/opencode/hashes.json
+++ b/pkgs/by-name/op/opencode/hashes.json
@@ -1,7 +1,7 @@
 {
   "node_modules": {
     "aarch64-linux": "sha256-nNzDvqsFLJdZYDjvuYAcohnGnqNiGiS1mI9zAeKPr/U=",
-    "x86_64-linux": "sha256-rrW97K4eNtW3gGxu49BdzL6p8/goHBi3IT6z0IcQY0A=",
+    "x86_64-linux": "sha256-UpbObWlpF90lRmMLyoqJdLWcZL6lOHwZ+OyEzCC2Oag=",
     "aarch64-darwin": "sha256-joKBnXYVtDiJeq7sdDZwseXdNIjXM6BO3RqLTvq8kTQ=",
     "x86_64-darwin": "sha256-6hLqaOP6qxnkUPHsWvlD96SjXRrbqWLeExWwlRgrUdg="
   }
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 1eb440b9b922..30f6aa863cc1 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -14,12 +14,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "1.0.35";
+  version = "1.0.44";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0IFlFWMPu9ynrpu/bYJK2xOgZc+lCSQOSV2WfD0KY3w=";
+    hash = "sha256-jxE7Ho5Rg4mXRlwD+/cnI2eVge4pFYIibFmbGWDKSFA=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
