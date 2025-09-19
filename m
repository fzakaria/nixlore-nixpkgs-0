From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-kadmin-rs: add risson as maintainer
Date: Fri, 19 Sep 2025 14:39:19 +0000
Message-ID: <444364.patch.8c33ed04ee9a@nixpkgs.nixlore.dev>
In-Reply-To: <444364@nixpkgs.nixlore.dev>
References: <444364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444364/commits/8c33ed04ee9ab57ecec5399f746bbeb8d7845a46
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 pkgs/development/python-modules/python-kadmin-rs/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
index 2faaef303eb4..5c45c36cd4ef 100644
--- a/pkgs/development/python-modules/python-kadmin-rs/default.nix
+++ b/pkgs/development/python-modules/python-kadmin-rs/default.nix
@@ -62,6 +62,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/authentik-community/kadmin-rs";
     changelog = "https://github.com/authentik-community/kadmin-rs/releases/tag/kadmin%2Fversion%2F${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jvanbruegge ];
+    maintainers = with lib.maintainers; [
+      jvanbruegge
+      risson
+    ];
   };
 }
