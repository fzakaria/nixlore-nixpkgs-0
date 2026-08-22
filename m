From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: replace systemd dependency with systemdLibs
Date: Sat, 22 Aug 2026 00:12:34 +0000
Message-ID: <555245.patch.71ab0025c5ce@nixpkgs.nixlore.dev>
In-Reply-To: <555245@nixpkgs.nixlore.dev>
References: <555245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555245/commits/71ab0025c5ce42e34ed918b753b73aefda4d2aaa
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slack/linux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index 76bda8c2438a..b6209d63f942 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -37,7 +37,7 @@
   nss,
   pango,
   pipewire,
-  systemd,
+  systemdLibs,
   wayland,
   xdg-utils,
   libxtst,
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
       pango
       pipewire
       stdenv.cc.cc
-      systemd
+      systemdLibs
       wayland
       libx11
       libxscrnsaver
