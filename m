From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.virt-firmware: 25.12 -> 26.2
Date: Thu, 02 Oct 2025 12:27:40 +0000
Message-ID: <447983.patch.380cb6beb21b@nixpkgs.nixlore.dev>
In-Reply-To: <447983@nixpkgs.nixlore.dev>
References: <447983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447983/commits/380cb6beb21b086fc5cf4bff5ff4ecb076bb3f13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/virt-firmware/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/virt-firmware/default.nix b/pkgs/development/python-modules/virt-firmware/default.nix
index 8f7da3cde22a..b79f50edd7a8 100644
--- a/pkgs/development/python-modules/virt-firmware/default.nix
+++ b/pkgs/development/python-modules/virt-firmware/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "virt-firmware";
-  version = "25.12";
+  version = "26.2";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "kraxel";
     repo = "virt-firmware";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sopmWZ8CdLuc0R+QN7MSoqT9kURzOyh9CgbreKuvANw=";
+    hash = "sha256-WIIL5RtZ8hjgTghB3aT2I1umZTHmVS1lnSM7OtyxEN0=";
   };
 
   build-system = [ setuptools ];
