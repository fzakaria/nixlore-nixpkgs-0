From: "ruffsl" <roxfoxpox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add upower to build and nativeBuild inputs for solaar
Date: Thu, 30 Oct 2025 21:24:20 +0000
Message-ID: <457096.patch.5bc3ce77731b@nixpkgs.nixlore.dev>
In-Reply-To: <457096@nixpkgs.nixlore.dev>
References: <457096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457096/commits/5bc3ce77731b2bc4be06cc525f701d38b08167e2
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solaar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
index 6d00e2eba85a..62f0dd26178b 100644
--- a/pkgs/by-name/so/solaar/package.nix
+++ b/pkgs/by-name/so/solaar/package.nix
@@ -8,6 +8,7 @@
   gdk-pixbuf,
   libappindicator,
   librsvg,
+  upower,
   udevCheckHook,
   acl,
 }:
@@ -42,6 +43,7 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [
     libappindicator
     librsvg
+    upower
   ];
 
   propagatedBuildInputs = with python3Packages; [
