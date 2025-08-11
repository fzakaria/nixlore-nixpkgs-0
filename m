From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remarkable-mouse: add missing dependency
Date: Mon, 11 Aug 2025 19:32:04 +0000
Message-ID: <432908.patch.1bc1e2755c91@nixpkgs.nixlore.dev>
In-Reply-To: <432908@nixpkgs.nixlore.dev>
References: <432908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432908/commits/1bc1e2755c91336284b6aff295fe95bf953cfa14
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remarkable/remarkable-mouse/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
index ec12849f5547..efba16ebe805 100644
--- a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
+++ b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
@@ -23,6 +23,7 @@ buildPythonApplication rec {
     paramiko
     pynput
     libevdev
+    tkinter
   ];
 
   # no tests
