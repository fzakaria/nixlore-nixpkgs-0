From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ax25-apps: use nativeBuildInputs
Date: Fri, 05 Sep 2025 14:26:26 +0000
Message-ID: <440435.patch.ecd91ce14ca4@nixpkgs.nixlore.dev>
In-Reply-To: <440435@nixpkgs.nixlore.dev>
References: <440435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440435/commits/ecd91ce14ca4761ef41e89133450bb7c3763fb42
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/ax25-apps/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ax/ax25-apps/package.nix b/pkgs/by-name/ax/ax25-apps/package.nix
index 457104485fd4..7c0b43d7f583 100644
--- a/pkgs/by-name/ax/ax25-apps/package.nix
+++ b/pkgs/by-name/ax/ax25-apps/package.nix
@@ -11,8 +11,9 @@ stdenv.mkDerivation {
   pname = "ax25-apps";
   version = "0.0.8-rc5-unstable-2021-05-13";
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs = [
-    autoreconfHook
     libax25
     ncurses
   ];
