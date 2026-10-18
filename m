From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.bsuite: add missing immutabledict
Date: Sun, 18 Oct 2026 12:54:01 +0000
Message-ID: <575599.patch.f16a651f0b76@nixpkgs.nixlore.dev>
In-Reply-To: <575599@nixpkgs.nixlore.dev>
References: <575599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575599/commits/f16a651f0b764c46da0712e36bc7c7f6112b65e4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsuite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index f581ab633da4..76ac08a35eaa 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -12,6 +12,7 @@
   dm-tree,
   frozendict,
   gym,
+  immutabledict,
   matplotlib,
   mizani,
   pandas,
@@ -52,6 +53,7 @@ buildPythonPackage (finalAttrs: {
     dm-tree
     frozendict
     gym
+    immutabledict
     matplotlib
     mizani
     pandas
