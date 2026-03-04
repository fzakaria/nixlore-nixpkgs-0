From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/53] python313Packages.bimmer-connected: mark broken
Date: Wed, 04 Mar 2026 01:57:25 +0000
Message-ID: <496442.patch.d40682e7d764@nixpkgs.nixlore.dev>
In-Reply-To: <496442@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442/commits/d40682e7d764e5cc17322e985880f6e42bdb835f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bimmer-connected/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bimmer-connected/default.nix b/pkgs/development/python-modules/bimmer-connected/default.nix
index f734e52af2ac..7ef9df343f09 100644
--- a/pkgs/development/python-modules/bimmer-connected/default.nix
+++ b/pkgs/development/python-modules/bimmer-connected/default.nix
@@ -76,5 +76,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/bimmerconnected/bimmer_connected";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
+    # https://github.com/bimmerconnected/bimmer_connected#library-not-working-anymore-due-to-changes-at-bmw-side
+    broken = true;
   };
 }
