From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xmonad_log_applet: fix version, switch to finalAttrs
Date: Tue, 28 Jul 2026 00:15:14 +0000
Message-ID: <546494.patch.72289841da04@nixpkgs.nixlore.dev>
In-Reply-To: <546494@nixpkgs.nixlore.dev>
References: <546494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546494/commits/72289841da045a0430cdb11f070784c02fbe9cac
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmonad-log-applet/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xm/xmonad-log-applet/package.nix b/pkgs/by-name/xm/xmonad-log-applet/package.nix
index 996350e14a1e..30b82bba6f50 100644
--- a/pkgs/by-name/xm/xmonad-log-applet/package.nix
+++ b/pkgs/by-name/xm/xmonad-log-applet/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xmonad-log-applet";
   name = "xmonad-log-applet-${desktopSupport}-${finalAttrs.version}";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "kalj";
     repo = "xmonad-log-applet";
