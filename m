From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tty-clock: fix version scheme
Date: Mon, 20 Jul 2026 10:48:33 +0000
Message-ID: <543806.patch.6ad86a760654@nixpkgs.nixlore.dev>
In-Reply-To: <543806@nixpkgs.nixlore.dev>
References: <543806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543806/commits/6ad86a760654c1baaa56f11d0236c003e27a171d
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tty-clock/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/tty-clock/package.nix b/pkgs/by-name/tt/tty-clock/package.nix
index 0562f5b3ff84..a92f1bc7b268 100644
--- a/pkgs/by-name/tt/tty-clock/package.nix
+++ b/pkgs/by-name/tt/tty-clock/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "tty-clock";
-  version = "2.3+unstable=2021-04-07";
+  version = "2.3-unstable-2021-04-07";
 
   src = fetchFromGitHub {
     owner = "xorg62";
