From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.gevent-eventemitter: Remove weirdrock from maintainers
Date: Fri, 05 Jun 2026 10:12:38 +0000
Message-ID: <528328.patch.ae1153b9b346@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328/commits/ae1153b9b3465ed243d7b31696175284d2a5fe83
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Request for removal: https://github.com/NixOS/nixpkgs/pull/528328#pullrequestreview-4527961416.
---
 .../python-modules/gevent-eventemitter/default.nix            | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gevent-eventemitter/default.nix b/pkgs/development/python-modules/gevent-eventemitter/default.nix
index d6ec63359584..696d6195211c 100644
--- a/pkgs/development/python-modules/gevent-eventemitter/default.nix
+++ b/pkgs/development/python-modules/gevent-eventemitter/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/rossengeorgiev/gevent-eventemitter";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ weirdrock ];
+    maintainers = with lib.maintainers; [
+      adda
+    ];
   };
 }
