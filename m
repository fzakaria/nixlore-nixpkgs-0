From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retrospy: 6.10 -> 6.11
Date: Mon, 02 Nov 2026 15:29:58 +0000
Message-ID: <582280.patch.f646ce8245c0@nixpkgs.nixlore.dev>
In-Reply-To: <582280@nixpkgs.nixlore.dev>
References: <582280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582280/commits/f646ce8245c0a72997a4f567363f72608d5934ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retrospy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/retrospy/package.nix b/pkgs/by-name/re/retrospy/package.nix
index d2744d80d1e1..5fdb89304d89 100644
--- a/pkgs/by-name/re/retrospy/package.nix
+++ b/pkgs/by-name/re/retrospy/package.nix
@@ -8,13 +8,13 @@
   runCommandLocal,
 }:
 let
-  version = "6.10";
+  version = "6.11";
 
   src = fetchFromGitHub {
     owner = "retrospy";
     repo = "RetroSpy";
     rev = "v${version}";
-    hash = "sha256-XupMQRBhX0w6Qv7t0BPhkrjDTOm5HdpLCLSq0gbC3Mk=";
+    hash = "sha256-EXw60Q4GQ6wJr2G7vjmhwv6Fx8PoLnKlGGuogYkYZ60=";
   };
 
   executables = [
