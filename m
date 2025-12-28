From: "Bert Proesmans" <bproesmans@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] routedns: 0.1.51 -> 0.1.128
Date: Sun, 28 Dec 2025 21:44:51 +0000
Message-ID: <474893.patch.4e8206076bfd@nixpkgs.nixlore.dev>
In-Reply-To: <474893@nixpkgs.nixlore.dev>
References: <474893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474893/commits/4e8206076bfdc808fe6b689cd141f7a207cec26f
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/routedns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/routedns/package.nix b/pkgs/by-name/ro/routedns/package.nix
index 730347f56851..791558a6393d 100644
--- a/pkgs/by-name/ro/routedns/package.nix
+++ b/pkgs/by-name/ro/routedns/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "routedns";
-  version = "0.1.51";
+  version = "0.1.128";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "routedns";
     rev = "v${version}";
-    hash = "sha256-9H/l6EAbrNwD2DnweBqjmcoaJEnTH9BdGn2x/ZC3us4=";
+    hash = "sha256-jUk0wa+hw0MIXnV1K/n19rGRKKolEf6q+dtKHmnuj3I=";
   };
 
-  vendorHash = "sha256-yOYeMYAXa1jok8QwGtYsvuUGgIXEjZGo6+FiDQkZwUU=";
+  vendorHash = "sha256-woInU618JPwVxGDJDZQ6+j9wY6qNSB5Xu8wXf7s2qvQ=";
 
   subPackages = [ "./cmd/routedns" ];
 
