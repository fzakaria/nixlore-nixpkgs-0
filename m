From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.logassert: update maintainers list
Date: Thu, 11 Sep 2025 17:06:56 +0000
Message-ID: <442100.patch.0f5d6b4bae38@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/0f5d6b4bae383b3e67aef3bde7162b1b7f0b2418
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logassert/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/logassert/default.nix b/pkgs/development/python-modules/logassert/default.nix
index 52251a53e138..780b3cdbfc9f 100644
--- a/pkgs/development/python-modules/logassert/default.nix
+++ b/pkgs/development/python-modules/logassert/default.nix
@@ -36,7 +36,11 @@ buildPythonPackage rec {
     homepage = "https://github.com/facundobatista/logassert";
     changelog = "https://github.com/facundobatista/logassert/releases/tag/${src.tag}";
     license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ jnsgruk ];
+    maintainers = with lib.maintainers; [
+      adhityaravi
+      bepri
+      dstathis
+    ];
     platforms = lib.platforms.linux;
   };
 }
