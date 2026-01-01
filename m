From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2025-12-23 -> 0.4.0-unstable-2025-12-30
Date: Thu, 01 Jan 2026 03:54:56 +0000
Message-ID: <475784.patch.5348ef5c8415@nixpkgs.nixlore.dev>
In-Reply-To: <475784@nixpkgs.nixlore.dev>
References: <475784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475784/commits/5348ef5c841538f7a5905ffc87aaa69af6882168
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index a370e2fb8643..945eba129ad6 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2025-12-23";
+  version = "0.4.0-unstable-2025-12-30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "79cb755ff71afe2266da4a4aa40e573929d7b071";
-    hash = "sha256-LyHS4LG2e70IAPKLFwAdcfjDyNJNU2etG7VzEnvQy6g=";
+    rev = "412685c82eecd3b05d43ffbd09b34466238d3e6e";
+    hash = "sha256-bYpJrYQHP+/pXzikBJ0ZxQYThLeGo4UE88leJKbzVNo=";
   };
 
   nativeBuildInputs = [
