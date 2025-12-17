From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uni: 2.8.0 -> 2.9.0
Date: Wed, 17 Dec 2025 02:49:38 +0000
Message-ID: <471540.patch.19d9da419962@nixpkgs.nixlore.dev>
In-Reply-To: <471540@nixpkgs.nixlore.dev>
References: <471540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471540/commits/19d9da4199627668b15533f62a9acc69cac632a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uni/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/uni/package.nix b/pkgs/by-name/un/uni/package.nix
index b3a8e07286ec..2f8741a9cf5f 100644
--- a/pkgs/by-name/un/uni/package.nix
+++ b/pkgs/by-name/un/uni/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "uni";
-  version = "2.8.0";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "arp242";
     repo = "uni";
     tag = "v${version}";
-    hash = "sha256-LSmQtndWBc7wCYBnyaeDb4Le4PQPcSO8lTp+CSC2jbc=";
+    hash = "sha256-+n+QExNCk5QsavO0Kj/e12v4xFJDnXprJGjyk2i/ioY=";
   };
 
-  vendorHash = "sha256-4w5L5Zg0LJX2v4mqLLjAvEdh3Ad69MLa97SR6RY3fT4=";
+  vendorHash = "sha256-8nl7iFMmoGuC3pEVi6HqXdwFCKvCDi3DMwRQFjfBC7Y=";
 
   ldflags = [
     "-s"
