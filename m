From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pantheon.elementary-capnet-assist: 8.0.2 -> 9.0.0
Date: Thu, 15 Oct 2026 16:11:35 +0000
Message-ID: <574518.patch.2feb2b387e15@nixpkgs.nixlore.dev>
In-Reply-To: <574518@nixpkgs.nixlore.dev>
References: <574518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574518/commits/2feb2b387e15813b725c885093ad83bd272abb98
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/services/elementary-capnet-assist/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/services/elementary-capnet-assist/default.nix b/pkgs/desktops/pantheon/services/elementary-capnet-assist/default.nix
index bb725f136b18..4d98e1d9e8c2 100644
--- a/pkgs/desktops/pantheon/services/elementary-capnet-assist/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-capnet-assist/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "elementary-capnet-assist";
-  version = "8.0.2";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "capnet-assist";
     rev = version;
-    hash = "sha256-HowrCYOVSYSOCRpTIXFfw4lLUulXY6j5QcxJOBMo984=";
+    hash = "sha256-IEitFJnQECEkT8eafPZ+9hPQuWoTbqfsoUh1zUfOHYM=";
   };
 
   nativeBuildInputs = [
