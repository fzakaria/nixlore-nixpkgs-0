From: "SeqBra" <ignorethis@ally.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libportal: 0.9.1 -> 0.10.0 - #548917
Date: Mon, 03 Aug 2026 20:12:00 +0000
Message-ID: <548917.patch.db1db3142018@nixpkgs.nixlore.dev>
In-Reply-To: <548917@nixpkgs.nixlore.dev>
References: <548917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548917/commits/db1db31420187b466677dc770592240ab480df31
X-GitHub-Login: SeqBra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libportal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libportal/package.nix b/pkgs/by-name/li/libportal/package.nix
index 13e196e9910d..9b95a024f901 100644
--- a/pkgs/by-name/li/libportal/package.nix
+++ b/pkgs/by-name/li/libportal/package.nix
@@ -22,7 +22,7 @@ assert
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libportal" + lib.optionalString (variant != null) "-${variant}";
-  version = "0.9.1";
+  version = "0.10.0";
 
   outputs = [
     "out"
@@ -34,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "flatpak";
     repo = "libportal";
     rev = finalAttrs.version;
-    sha256 = "sha256-CXI4rBr9wxLUX537d6SNNf8YFR/J6YdeROlFt3edeOU=";
-  };
+    sha256 = "sha256-vU3jnHxCvxZMSJOh5hzkCB8uuE0NnbnZM7+eQ6a5+oI=";
+};
 
   depsBuildBuild = [
     pkg-config
