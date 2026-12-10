From: "Odysseas Georgoudis" <odygrd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quill-log: 14.0.0 -> 14.1.0
Date: Thu, 10 Dec 2026 01:19:58 +0000
Message-ID: <600116.patch.4ac9c09b5aba@nixpkgs.nixlore.dev>
In-Reply-To: <600116@nixpkgs.nixlore.dev>
References: <600116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600116/commits/4ac9c09b5aba64131ea4d4f46d95c7f3af2b619b
X-GitHub-Login: odygrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-log/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quill-log/package.nix b/pkgs/by-name/qu/quill-log/package.nix
index 0af530d91b54..aa6896243bd0 100644
--- a/pkgs/by-name/qu/quill-log/package.nix
+++ b/pkgs/by-name/qu/quill-log/package.nix
@@ -7,22 +7,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quill-log";
-  version = "14.0.0";
+  version = "14.1.0";
 
   src = fetchFromGitHub {
     owner = "odygrd";
     repo = "quill";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PGEjbONnAckZb6tg+CylLTMJhdrxEce48UgRZ6Ntr2I=";
+    hash = "sha256-pCnaCzNggjIpm/UIBZ5X/p7HB59yaujaKwUPaBakWGA=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   meta = {
     homepage = "https://github.com/odygrd/quill";
-    changelog = "https://github.com/odygrd/quill/blob/master/CHANGELOG.md";
+    changelog = "https://github.com/odygrd/quill/releases/tag/v${finalAttrs.version}";
     downloadPage = "https://github.com/odygrd/quill";
-    description = "Asynchronous Low Latency C++17 Logging Library";
+    description = "Easy-to-use, low-latency asynchronous C++17 logging and metrics library";
     platforms = lib.platforms.all;
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.odygrd ];
