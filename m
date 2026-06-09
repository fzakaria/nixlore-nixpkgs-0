From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] untrunc-anthwlock: 0-unstable-2026-02-04 -> 0-unstable-2026-06-05
Date: Tue, 09 Jun 2026 07:58:16 +0000
Message-ID: <529805.patch.1ec057118cff@nixpkgs.nixlore.dev>
In-Reply-To: <529805@nixpkgs.nixlore.dev>
References: <529805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529805/commits/1ec057118cffa0aad9534a97cffc1c89a2c40430
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/untrunc-anthwlock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/untrunc-anthwlock/package.nix b/pkgs/by-name/un/untrunc-anthwlock/package.nix
index 963fab954413..9a2323cd0c06 100644
--- a/pkgs/by-name/un/untrunc-anthwlock/package.nix
+++ b/pkgs/by-name/un/untrunc-anthwlock/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "untrunc-anthwlock";
-  version = "0-unstable-2026-02-04";
+  version = "0-unstable-2026-06-05";
 
   src = fetchFromGitHub {
     owner = "anthwlock";
     repo = "untrunc";
-    rev = "d286625fb51bf67b7f8536ce7d0340455d3b208b";
-    hash = "sha256-qW9ql5oqu1r9weRptUQuBokg5Una6HwuI4P6kVe3NZ0=";
+    rev = "a87f33aa36fb0e174eebad92434d2f9fc3a749da";
+    hash = "sha256-zF/HE+uToC7YJ59YrEdvb2GVByeAUiT05rxSIoBEJaA=";
   };
 
   nativeBuildInputs = [
