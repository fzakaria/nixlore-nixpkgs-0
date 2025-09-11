From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] python3Packages.spdx-lookup: update maintainers list
Date: Thu, 11 Sep 2025 08:50:53 +0000
Message-ID: <441995.patch.ce71474a869a@nixpkgs.nixlore.dev>
In-Reply-To: <441995@nixpkgs.nixlore.dev>
References: <441995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441995/commits/ce71474a869af48d0b07477180301618690c2f9b
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spdx-lookup/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/spdx-lookup/default.nix b/pkgs/development/python-modules/spdx-lookup/default.nix
index 1aa939d55223..ab77c86063b6 100644
--- a/pkgs/development/python-modules/spdx-lookup/default.nix
+++ b/pkgs/development/python-modules/spdx-lookup/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage rec {
     homepage = "https://github.com/bbqsrc/spdx-lookup-python";
     changelog = "https://github.com/bbqsrc/spdx-lookup-python/releases/tag/v${version}";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ jnsgruk ];
+    maintainers = with lib.maintainers; [
+      adhityaravi
+      bepri
+      dstathis
+    ];
   };
 }
