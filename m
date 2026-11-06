From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxflat: 1.37.1 -> 1.37.2
Date: Fri, 06 Nov 2026 13:43:19 +0000
Message-ID: <584017.patch.6256c04f905d@nixpkgs.nixlore.dev>
In-Reply-To: <584017@nixpkgs.nixlore.dev>
References: <584017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584017/commits/6256c04f905d2002888fc34a84775dc7739fe051
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxflat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
index e5ccdefdcded..b65151b44e88 100644
--- a/pkgs/by-name/bo/boxflat/package.nix
+++ b/pkgs/by-name/bo/boxflat/package.nix
@@ -14,14 +14,14 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "boxflat";
-  version = "1.37.1";
+  version = "1.37.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lawstorant";
     repo = "boxflat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-509wOfzfbiMujaM8kaPHoWk8IhYlrgZnyom2PQpRqss=";
+    hash = "sha256-UDgW3Tpn5zVHVWRXmJnEYyiDE5H3IkDV+8MGb6Zg4as=";
   };
 
   build-system = [ python3Packages.setuptools ];
