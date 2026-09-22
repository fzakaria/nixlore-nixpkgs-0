From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libusbgx: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:49:43 +0000
Message-ID: <565854.patch.6d17971ab21c@nixpkgs.nixlore.dev>
In-Reply-To: <565854@nixpkgs.nixlore.dev>
References: <565854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565854/commits/6d17971ab21cc9e1f3b9b63e337feae5d6876733
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/li/libusbgx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libusbgx/package.nix b/pkgs/by-name/li/libusbgx/package.nix
index 81f68f5b28c4..bdec752d21f2 100644
--- a/pkgs/by-name/li/libusbgx/package.nix
+++ b/pkgs/by-name/li/libusbgx/package.nix
@@ -8,7 +8,7 @@
 }:
 stdenv.mkDerivation {
   pname = "libusbgx";
-  version = "unstable-2021-10-31";
+  version = "0-unstable-2021-10-31";
   src = fetchFromGitHub {
     owner = "linux-usb-gadgets";
     repo = "libusbgx";
