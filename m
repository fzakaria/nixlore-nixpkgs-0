From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabtap: 1.45.0 -> 1.46.0
Date: Mon, 16 Nov 2026 08:14:22 +0000
Message-ID: <588924.patch.46e2f17f580c@nixpkgs.nixlore.dev>
In-Reply-To: <588924@nixpkgs.nixlore.dev>
References: <588924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588924/commits/46e2f17f580cda913479523992afec7ac7ae8ea1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabtap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rabtap/package.nix b/pkgs/by-name/ra/rabtap/package.nix
index c218e787c53e..46e54c86ea35 100644
--- a/pkgs/by-name/ra/rabtap/package.nix
+++ b/pkgs/by-name/ra/rabtap/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rabtap";
-  version = "1.45.0";
+  version = "1.46.0";
 
   src = fetchFromGitHub {
     owner = "jandelgado";
     repo = "rabtap";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-1cNwNqbvF+i5GgzRD3RyFesGjA4/kJWFotPjJC+r/7g=";
+    sha256 = "sha256-d70Oqv3CD38DOJ88ycVZOkjCX4a8siZhOFRtvfjuNZk=";
   };
 
-  vendorHash = "sha256-fp605VqspavEFQESP7yY6VG80ZpV6h33uhj2hoQiDKk=";
+  vendorHash = "sha256-zSICLdll9Hrn6VsRMxk4hxhzSnLel1aVM7OImuj2hn8=";
 
   ldflags = [
     "-X main.BuildVersion=v${finalAttrs.version}"
