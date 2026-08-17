From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeronoi: 0.2.2 -> 0.4.2
Date: Mon, 17 Aug 2026 08:12:22 +0000
Message-ID: <553567.patch.3275d463cf16@nixpkgs.nixlore.dev>
In-Reply-To: <553567@nixpkgs.nixlore.dev>
References: <553567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553567/commits/3275d463cf16d02e279eec53824713a29861a437
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valeronoi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valeronoi/package.nix b/pkgs/by-name/va/valeronoi/package.nix
index 1e6295b08e30..1c4c3174c646 100644
--- a/pkgs/by-name/va/valeronoi/package.nix
+++ b/pkgs/by-name/va/valeronoi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valeronoi";
-  version = "0.2.2";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "ccoors";
     repo = "valeronoi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5KXVSIqWDkXnpO+qgBzFtbJb444RW8dIVXp8Y/aAOrk=";
+    hash = "sha256-SQnUP1aQftT4aIedG1tYAiqHwIUesrXtoxh9KE36NNo=";
   };
 
   buildInputs = [
