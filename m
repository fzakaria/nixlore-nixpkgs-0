From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] zenoh-cpp: 1.10.1 -> 1.10.2
Date: Wed, 28 Oct 2026 23:14:27 +0000
Message-ID: <580286.patch.ff208b9a57cd@nixpkgs.nixlore.dev>
In-Reply-To: <580286@nixpkgs.nixlore.dev>
References: <580286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580286/commits/ff208b9a57cdff3808418fea778327ec42c1bf01
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-cpp/package.nix b/pkgs/by-name/ze/zenoh-cpp/package.nix
index 01281b55c50f..90822c7d9622 100644
--- a/pkgs/by-name/ze/zenoh-cpp/package.nix
+++ b/pkgs/by-name/ze/zenoh-cpp/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenoh-cpp";
-  version = "1.10.1"; # nixpkgs-update: no auto update
+  version = "1.10.2"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-cpp";
     tag = finalAttrs.version;
-    hash = "sha256-DSAqzca+KpbAyrqxQS3qflAFpHJgPCdu8tKffqk4DWY=";
+    hash = "sha256-2RmbKYKMFJlfWCx3JwXnwoVArZHiLt7ovTr3XIaege0=";
   };
 
   cmakeFlags = [
