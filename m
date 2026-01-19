From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.obspy: 1.4.2-unstable-2025-08-21 -> 1.5.0
Date: Mon, 19 Jan 2026 15:26:30 +0000
Message-ID: <481658.patch.a9237a2dc2c4@nixpkgs.nixlore.dev>
In-Reply-To: <481658@nixpkgs.nixlore.dev>
References: <481658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481658/commits/a9237a2dc2c45092eb07a7d3d632d5b6c280c9c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/obspy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/obspy/default.nix b/pkgs/development/python-modules/obspy/default.nix
index c9dd4f7b46a2..ff89222dbd8e 100644
--- a/pkgs/development/python-modules/obspy/default.nix
+++ b/pkgs/development/python-modules/obspy/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "obspy";
-  version = "1.4.2-unstable-2025-08-21";
+  version = "1.5.0";
   pyproject = true;
 
   # Applies a gcc fix that can't be applied as a patch due to other repo changes
