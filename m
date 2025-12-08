From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedifetcher: 7.1.16 -> 7.1.17
Date: Mon, 08 Dec 2025 04:43:42 +0000
Message-ID: <468871.patch.e1cb48bc6be6@nixpkgs.nixlore.dev>
In-Reply-To: <468871@nixpkgs.nixlore.dev>
References: <468871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468871/commits/e1cb48bc6be6e06b384723a1abf24f5dbd1c1510
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fedifetcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fedifetcher/package.nix b/pkgs/by-name/fe/fedifetcher/package.nix
index 29247fb8dc72..d7b2f6709526 100644
--- a/pkgs/by-name/fe/fedifetcher/package.nix
+++ b/pkgs/by-name/fe/fedifetcher/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fedifetcher";
-  version = "7.1.16";
+  version = "7.1.17";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "nanos";
     repo = "FediFetcher";
     tag = "v${version}";
-    hash = "sha256-8eSzXstOOEx+yzwjcSgQfv8c0d+1gsVemzGG/U1TWEo=";
+    hash = "sha256-jFUT+s2tQ3gTYLbrEgKGrBI+Pi9n12drPCWIHmFZx14=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
