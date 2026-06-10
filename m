From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.usb-monitor: enable __structuredAttrs
Date: Wed, 10 Jun 2026 15:05:40 +0000
Message-ID: <530397.patch.c4c62ae3f013@nixpkgs.nixlore.dev>
In-Reply-To: <530397@nixpkgs.nixlore.dev>
References: <530397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530397/commits/c4c62ae3f013ec59a1e3ab535b7ecbc31ef34559
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/usb-monitor/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/usb-monitor/default.nix b/pkgs/development/python-modules/usb-monitor/default.nix
index 79563477b1b5..23aff6cc4dff 100644
--- a/pkgs/development/python-modules/usb-monitor/default.nix
+++ b/pkgs/development/python-modules/usb-monitor/default.nix
@@ -10,6 +10,8 @@ buildPythonPackage (finalAttrs: {
   version = "1.23";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "usb_monitor";
