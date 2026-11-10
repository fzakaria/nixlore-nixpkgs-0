From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb-connector-java: 3.5.11 -> 4.0.0
Date: Tue, 10 Nov 2026 16:45:19 +0000
Message-ID: <586242.patch.b8b05867939a@nixpkgs.nixlore.dev>
In-Reply-To: <586242@nixpkgs.nixlore.dev>
References: <586242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586242/commits/b8b05867939a50e57b0320e73f8322078e1bc0a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mariadb-connector-java/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mariadb-connector-java/package.nix b/pkgs/by-name/ma/mariadb-connector-java/package.nix
index 52f24263985b..1ac8f0897966 100644
--- a/pkgs/by-name/ma/mariadb-connector-java/package.nix
+++ b/pkgs/by-name/ma/mariadb-connector-java/package.nix
@@ -7,16 +7,16 @@
 
 maven.buildMavenPackage rec {
   pname = "mariadb-connector-java";
-  version = "3.5.11";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "mariadb-corporation";
     repo = "mariadb-connector-j";
     tag = version;
-    hash = "sha256-ov/v/0MX+5Pvh8PbPNhDATksULCjgnvw867HXs1X+8U=";
+    hash = "sha256-2a7km8HFGCeVI0nceBs/OtkXC4vW+Nvho7hxIWka89Q=";
   };
 
-  mvnHash = "sha256-tcUNqPNJQ61ZCesC6R3lEN4vnw4eqqHl17l1Nbw90uI=";
+  mvnHash = "sha256-IEgYKBRlmfxJF93OuNMSxOKAZ3S+rJb5wvye2fdAD0o=";
 
   mvnParameters = lib.escapeShellArgs [
     # Skip enrich-sbom: it needs the SBOM from makeBom, which Maven skips when offline
