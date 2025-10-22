From: "Jonathan Roemer" <jroemer@cytracom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add maintainer info
Date: Wed, 22 Oct 2025 19:25:17 +0000
Message-ID: <454651.patch.2fd48c6c8393@nixpkgs.nixlore.dev>
In-Reply-To: <454651@nixpkgs.nixlore.dev>
References: <454651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454651/commits/2fd48c6c839339670256a32a09b52f9a1c6cbcc3
X-GitHub-Login: pid1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/descope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/descope/default.nix b/pkgs/development/python-modules/descope/default.nix
index 5988d42026ab..2edb73d97f35 100644
--- a/pkgs/development/python-modules/descope/default.nix
+++ b/pkgs/development/python-modules/descope/default.nix
@@ -49,6 +49,6 @@ buildPythonPackage rec {
     homepage = "https://descope.com/";
     changelog = "https://github.com/descope/python-sdk/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ pid1 ];
   };
-}
\ No newline at end of file
+}
