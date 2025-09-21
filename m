From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratchet: 0.10.2 -> 0.11.4
Date: Sun, 21 Sep 2025 15:07:03 +0000
Message-ID: <444990.patch.5c927ff3ab8b@nixpkgs.nixlore.dev>
In-Reply-To: <444990@nixpkgs.nixlore.dev>
References: <444990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444990/commits/5c927ff3ab8bb640e202bdd8d3d7dec7e45e96f0
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Cameron Smith <cameron.ray.smith@gmail.com>
---
 pkgs/by-name/ra/ratchet/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
index 590cc95a2b8f..f93c9b0209ad 100644
--- a/pkgs/by-name/ra/ratchet/package.nix
+++ b/pkgs/by-name/ra/ratchet/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule rec {
   pname = "ratchet";
-  version = "0.10.2";
+  version = "0.11.4";
 
   # ratchet uses the git sha-1 in the version string, e.g.
   #
@@ -20,13 +20,13 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "sethvargo";
     repo = "ratchet";
-    rev = "ee93c849418d0b9316703bb349055a4078ad205e";
-    hash = "sha256-pVpZB8WWGgFbu0iK6gM2lEaXN4IqDJ1lMtVnUfcE4MQ=";
+    rev = "8b4ca256dbed184350608a3023620f267f0a5253";
+    hash = "sha256-YpD5jvbPb8IDoMmkkeaWaozFKOYAfwqaOMDzRGmUDJs=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-KKHlegmvpmmUZGoiEawgSUwOPQEfTjfzTYvere1YAv4=";
+  vendorHash = "sha256-AsUTv183deQQGABLeff6DH9P8jFFlU9BHO5PcNCZloY=";
 
   subPackages = [ "." ];
 
