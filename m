From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetryPlugins.poetry-plugin-export: 1.9.0-unstable-2025-09-14 -> 1.10.0
Date: Fri, 26 Sep 2025 18:10:45 +0000
Message-ID: <446420.patch.e749ea2f1ce6@nixpkgs.nixlore.dev>
In-Reply-To: <446420@nixpkgs.nixlore.dev>
References: <446420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446420/commits/e749ea2f1ce6540dc5405bde97d9b322423271fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix
index 2e7ed72134c2..1f08f34ea23b 100644
--- a/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix
+++ b/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "poetry-plugin-export";
-  version = "1.9.0-unstable-2025-09-14";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
