From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seahub: 11.0.12 -> 13.0.9-server
Date: Mon, 01 Sep 2025 10:15:38 +0000
Message-ID: <439131.patch.fbeeb9ba9fe3@nixpkgs.nixlore.dev>
In-Reply-To: <439131@nixpkgs.nixlore.dev>
References: <439131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439131/commits/fbeeb9ba9fe367e63e11f397df5d04b557b55138
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seahub/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/seahub/package.nix b/pkgs/by-name/se/seahub/package.nix
index b3c8baf90114..26378cf3b6ba 100644
--- a/pkgs/by-name/se/seahub/package.nix
+++ b/pkgs/by-name/se/seahub/package.nix
@@ -8,7 +8,7 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "seahub";
-  version = "11.0.12";
+  version = "13.0.9-server";
   pyproject = false;
 
   src = fetchFromGitHub {
