From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/42] plasticscm-client-gui: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:51 +0000
Message-ID: <597288.patch.950b8c29c41a@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/950b8c29c41a8bd22b513410c180bbe5e6cdef15
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f0b30929ea856474d6ae1afea03d05483623ef3)
---
 pkgs/by-name/pl/plasticscm-client-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plasticscm-client-gui/package.nix b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
index b0b185b04df8..2952ff21bee2 100644
--- a/pkgs/by-name/pl/plasticscm-client-gui/package.nix
+++ b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
@@ -46,7 +46,7 @@ buildFHSEnv {
       e2fsprogs.out
       keyutils.lib
       numactl.out
-      libz
+      zlib
 
       # Undocumented dependencies discovered from testing
       gtk3
