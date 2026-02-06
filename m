From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] targetcli-fb: 3.0.1 -> 3.0.2
Date: Fri, 06 Feb 2026 10:18:40 +0000
Message-ID: <487581.patch.594e4b9171fe@nixpkgs.nixlore.dev>
In-Reply-To: <487581@nixpkgs.nixlore.dev>
References: <487581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487581/commits/594e4b9171fe3bd858a5520be5a3ed13bd140fd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/targetcli-fb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/targetcli-fb/package.nix b/pkgs/by-name/ta/targetcli-fb/package.nix
index a8db141a5e64..c5769c06843a 100644
--- a/pkgs/by-name/ta/targetcli-fb/package.nix
+++ b/pkgs/by-name/ta/targetcli-fb/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "targetcli-fb";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "targetcli-fb";
     tag = "v${version}";
-    hash = "sha256-jRujBgUdeJY8ekVBDscitajDhYohlx/BS4wn+jFkZSg=";
+    hash = "sha256-ajBKlgnXeksvEkewo93PIeqwI9X90NvLNf6YxzC0824=";
   };
 
   build-system = with python3Packages; [
