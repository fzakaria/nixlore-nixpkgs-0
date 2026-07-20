From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tart: 2.30.6 -> 2.33.0
Date: Mon, 20 Jul 2026 02:51:32 +0000
Message-ID: <543679.patch.f5add31d6262@nixpkgs.nixlore.dev>
In-Reply-To: <543679@nixpkgs.nixlore.dev>
References: <543679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543679/commits/f5add31d6262198c79d64dce63cce1d30f5249ce
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tart/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/tart/package.nix b/pkgs/by-name/ta/tart/package.nix
index e01a60ea1fe4..926e99c958ba 100644
--- a/pkgs/by-name/ta/tart/package.nix
+++ b/pkgs/by-name/ta/tart/package.nix
@@ -6,7 +6,7 @@
   # Softnet support ("--net-softnet") is disabled by default as it requires
   # passwordless-sudo when installed through nix. Alternatively users may install
   # softnet through other means with "setuid"-bit enabled.
-  # See https://github.com/cirruslabs/softnet#installing
+  # See https://github.com/openai/softnet#installing
   enableSoftnet ? false,
   softnet,
   nix-update-script,
@@ -14,11 +14,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.30.6";
+  version = "2.33.0";
 
   src = fetchurl {
-    url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart.tar.gz";
-    hash = "sha256-wepqDaJp1oRjGqEVrXUM/JO5gfAKc12AUkZUbfwwdx0=";
+    url = "https://github.com/openai/tart/releases/download/${finalAttrs.version}/tart.tar.gz";
+    hash = "sha256-iUaqS7RZq1Wp9bW843axBsQXqCKNO4kSXevtOvxq46c=";
   };
   sourceRoot = ".";
 
@@ -48,7 +48,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "macOS and Linux VMs on Apple Silicon to use in CI and other automations";
     homepage = "https://tart.run";
-    license = lib.licenses.fairsource09;
+    license = lib.licenses.fsl11Asl20;
     maintainers = with lib.maintainers; [
       emilytrau
       aduh95
