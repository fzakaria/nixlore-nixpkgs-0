From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-mac-integration: 3.0.1 -> 3.0.2
Date: Sat, 31 Oct 2026 16:53:39 +0000
Message-ID: <581470.patch.be78b0293270@nixpkgs.nixlore.dev>
In-Reply-To: <581470@nixpkgs.nixlore.dev>
References: <581470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581470/commits/be78b02932702598dd06aa333113c627309435e7
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-mac-integration/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-mac-integration/package.nix b/pkgs/by-name/gt/gtk-mac-integration/package.nix
index 6cbfc252c252..12180b9cbe04 100644
--- a/pkgs/by-name/gt/gtk-mac-integration/package.nix
+++ b/pkgs/by-name/gt/gtk-mac-integration/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation rec {
   pname = "gtk-mac-integration";
-  version = "3.0.1";
+  version = "3.0.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "gtk-mac-integration";
     rev = "gtk-mac-integration-${version}";
-    hash = "sha256-6k0pikco+6/XIB4A5Ej0qffopjivnUZiga6XjO6ogGk=";
+    hash = "sha256-sjMJlBG3wOEQZTDBQD1rirMtoRaDlbwG6xvYxs4H9HU=";
   };
 
   nativeBuildInputs = [
