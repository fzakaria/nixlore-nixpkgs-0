From: "Alberto" <4998029+c0d3m0nky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 2025.13 -> 2025.14
Date: Sun, 04 Jan 2026 07:29:34 +0000
Message-ID: <476791.patch.5efb8bfa93b1@nixpkgs.nixlore.dev>
In-Reply-To: <476791@nixpkgs.nixlore.dev>
References: <476791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476791/commits/5efb8bfa93b1e7ee4259f185db110c0a2826aa2a
X-GitHub-Login: c0d3m0nky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-vpn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index f1e2fd3474f1..ed6174c7df68 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -67,7 +67,7 @@ let
     systemd
   ];
 
-  version = "2025.13";
+  version = "2025.14";
 
   selectSystem =
     attrs:
@@ -79,8 +79,8 @@ let
   };
 
   hash = selectSystem {
-    x86_64-linux = "sha256-zgU6pBujCXBhDO9XAqpUSDNuQt5daQ1gVwopXwc0nGo=";
-    aarch64-linux = "sha256-BDrH99li0GWJ+/9QUrHfKxC1JExG3jvd0ujXPKhGM1c=";
+    x86_64-linux = "sha256-JHuYHi4uBHzMopa45ipwsdx/3Ox/FxN3lYhBACQOCkE=";
+    aarch64-linux = "sha256-miCh1x6sCcAbg9iX7SJzYcxJ8DIQVNdrg6b39ht8gTw=";
   };
 in
 
