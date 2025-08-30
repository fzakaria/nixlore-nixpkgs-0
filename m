From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.i3ipc: add pytest-timeout dependency
Date: Sat, 30 Aug 2025 22:00:19 +0000
Message-ID: <438729.patch.99a5b16b7606@nixpkgs.nixlore.dev>
In-Reply-To: <438729@nixpkgs.nixlore.dev>
References: <438729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438729/commits/99a5b16b7606934b54ae0a2181332a790cfd7a37
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i3ipc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index e63dc1f68c55..0b8411d7abe3 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -5,6 +5,7 @@
   xorg,
   pytest,
   pytest-asyncio,
+  pytest-timeout,
   pytest-xvfb,
   i3,
   xlib,
@@ -40,6 +41,7 @@ buildPythonPackage rec {
     pytest
     pytest-asyncio
     xdpyinfo
+    pytest-timeout
     pytest-xvfb
     xorg.xvfb
     i3
