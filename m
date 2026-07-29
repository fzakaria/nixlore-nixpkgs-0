From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-test-runner: fix version, use hash
Date: Wed, 29 Jul 2026 01:45:07 +0000
Message-ID: <546912.patch.4422046bf36b@nixpkgs.nixlore.dev>
In-Reply-To: <546912@nixpkgs.nixlore.dev>
References: <546912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546912/commits/4422046bf36bf38a7e074c5278aabc73ab9610c1
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-test-runner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbus-test-runner/package.nix b/pkgs/by-name/db/dbus-test-runner/package.nix
index 6bd0eda5ab3f..9d0aab6c09a8 100644
--- a/pkgs/by-name/db/dbus-test-runner/package.nix
+++ b/pkgs/by-name/db/dbus-test-runner/package.nix
@@ -17,12 +17,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dbus-test-runner";
-  version = "unstable-2019-10-02";
+  version = "19.04.0-unstable-2019-10-02";
 
   src = fetchbzr {
     url = "lp:dbus-test-runner";
     rev = "109";
-    sha256 = "sha256-4yH19X98SVqpviCBIWzIX6FYHWxCbREpuKCNjQuTFDk=";
+    hash = "sha256-4yH19X98SVqpviCBIWzIX6FYHWxCbREpuKCNjQuTFDk=";
   };
 
   patches = [
