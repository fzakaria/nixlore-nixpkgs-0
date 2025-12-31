From: "Petr Hodina" <phodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: fix Python dependencies
Date: Wed, 31 Dec 2025 23:30:37 +0000
Message-ID: <475736.patch.b882231ea415@nixpkgs.nixlore.dev>
In-Reply-To: <475736@nixpkgs.nixlore.dev>
References: <475736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475736/commits/b882231ea415e0588c26ed66080f7de9d7c31cb3
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop pylzma dependency due to build issue.
Use pycrytodomex as the correct module instead of pycrytodome

Signed-off-by: Petr Hodina <phodina@protonmail.com>
---
 pkgs/by-name/ed/edl/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edl/package.nix b/pkgs/by-name/ed/edl/package.nix
index 87b5fd6149ac..4d47204e498a 100644
--- a/pkgs/by-name/ed/edl/package.nix
+++ b/pkgs/by-name/ed/edl/package.nix
@@ -22,8 +22,7 @@ python3Packages.buildPythonPackage {
     pyusb
     pyserial
     docopt
-    pylzma
-    pycryptodome
+    pycryptodomex
     lxml
     colorama
     capstone
