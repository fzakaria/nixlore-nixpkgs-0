From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gede: 2.22.1 -> 2.23.1
Date: Sun, 11 Oct 2026 20:00:00 +0000
Message-ID: <572938.patch.5454fb6a7824@nixpkgs.nixlore.dev>
In-Reply-To: <572938@nixpkgs.nixlore.dev>
References: <572938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572938/commits/5454fb6a7824f6273c551123d0e1697e8ebcb993
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gede/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gede/package.nix b/pkgs/by-name/ge/gede/package.nix
index b03119072f3a..dde4ad736dbc 100644
--- a/pkgs/by-name/ge/gede/package.nix
+++ b/pkgs/by-name/ge/gede/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gede";
-  version = "2.22.1";
+  version = "2.23.1";
 
   src = fetchFromGitHub {
     owner = "jhn98032";
     repo = "gede";
     tag = "v${version}";
-    hash = "sha256-6YSrqLDuV4G/uvtYy4vzbwqrMFftMvZdp3kr3R436rs=";
+    hash = "sha256-jNV51hUCQ7Vcv677zHq1DSla8Oz3Z5ON9fX05pwiL4k=";
   };
 
   nativeBuildInputs = [
