From: "Nathan Gill" <nathan.j.gill@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] healthchecks: use `hash` instead of `sha256`
Date: Mon, 23 Mar 2026 12:19:13 +0000
Message-ID: <502573.patch.5c84753cfeb6@nixpkgs.nixlore.dev>
In-Reply-To: <502573@nixpkgs.nixlore.dev>
References: <502573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502573/commits/5c84753cfeb6643db2c0cdadc11917cac6c9e0c4
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/healthchecks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/healthchecks/package.nix b/pkgs/by-name/he/healthchecks/package.nix
index 971f5e5419cd..30d7ce694db8 100644
--- a/pkgs/by-name/he/healthchecks/package.nix
+++ b/pkgs/by-name/he/healthchecks/package.nix
@@ -22,7 +22,7 @@ py.pkgs.buildPythonApplication rec {
     owner = "healthchecks";
     repo = "healthchecks";
     tag = "v${version}";
-    sha256 = "sha256-zRPMa+AEE/wFP3FiYf+BdS3CduhWyGpvgg6/rlZrk7s=";
+    hash = "sha256-zRPMa+AEE/wFP3FiYf+BdS3CduhWyGpvgg6/rlZrk7s=";
   };
 
   propagatedBuildInputs = with py.pkgs; [
