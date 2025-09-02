From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cage: remove unused systemd dependency
Date: Tue, 02 Sep 2025 22:53:21 +0000
Message-ID: <439738.patch.aa725fdeba99@nixpkgs.nixlore.dev>
In-Reply-To: <439738@nixpkgs.nixlore.dev>
References: <439738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439738/commits/aa725fdeba9963ed389ff641aaf6209988adda7d
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cage/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/cage/package.nix b/pkgs/by-name/ca/cage/package.nix
index f556a169313c..af84ccaea812 100644
--- a/pkgs/by-name/ca/cage/package.nix
+++ b/pkgs/by-name/ca/cage/package.nix
@@ -14,7 +14,6 @@
   pixman,
   libxkbcommon,
   xcbutilwm,
-  systemd,
   libGL,
   libX11,
   xwayland ? null,
@@ -52,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     pixman
     libxkbcommon
     xcbutilwm
-    systemd
     libGL
     libX11
   ];
