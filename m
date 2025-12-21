From: "Mario" <2067324+mariolopjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] asus-ec-sensors: 0.1.0-unstable-2025-01-10 -> 0.1.0-unstable-2025-12-11
Date: Sun, 21 Dec 2025 17:10:50 +0000
Message-ID: <473022.patch.5c45455920b9@nixpkgs.nixlore.dev>
In-Reply-To: <473022@nixpkgs.nixlore.dev>
References: <473022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473022/commits/5c45455920b960407885611c96fa80afd06f46ad
X-GitHub-Login: mariolopjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds additional support for newer ASUS motherboards, including the more
recent B850 and X870 chipsets
---
 pkgs/os-specific/linux/asus-ec-sensors/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/asus-ec-sensors/default.nix b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
index 673bd579f716..08f3e367f8cc 100644
--- a/pkgs/os-specific/linux/asus-ec-sensors/default.nix
+++ b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   name = "asus-ec-sensors-${version}-${kernel.version}";
-  version = "0.1.0-unstable-2025-01-10";
+  version = "0.1.0-unstable-2025-12-11";
 
   src = fetchFromGitHub {
     owner = "zeule";
     repo = "asus-ec-sensors";
-    rev = "619d505b7055be618e9ba9d5e146fd641dbf3015";
-    sha256 = "sha256-vS8wNS53m495hmsI267R5Kq/j8Mo5491PJkUKRUpqPQ=";
+    rev = "0e73cd165c4d1baf8ce841604722c6981b7ba9d6";
+    sha256 = "sha256-qX+HmtBdm9bOJRnlpI/Ru0OCcUi8MQ29Y731yM9JEi0=";
   };
 
   hardeningDisable = [ "pic" ];
