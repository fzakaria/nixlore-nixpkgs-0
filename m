From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unflac: 1.3 -> 1.4
Date: Thu, 25 Dec 2025 12:39:03 +0000
Message-ID: <474090.patch.f229d26e6f28@nixpkgs.nixlore.dev>
In-Reply-To: <474090@nixpkgs.nixlore.dev>
References: <474090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474090/commits/f229d26e6f28ee898c99523e4ef780a494011d0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unflac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unflac/package.nix b/pkgs/by-name/un/unflac/package.nix
index 1b631300113d..49b147ad4132 100644
--- a/pkgs/by-name/un/unflac/package.nix
+++ b/pkgs/by-name/un/unflac/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "unflac";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchFromSourcehut {
     owner = "~ft";
     repo = "unflac";
     rev = version;
-    sha256 = "sha256-xJEVrzooNcS3zEKeF6DB7ZRZEjHfC7dGKgQfswxbD+U=";
+    sha256 = "sha256-1Mpo1eBjfAudl7Lc6DUstEnWlY6G4ZFT9jm9JoWxPlk=";
   };
 
-  vendorHash = "sha256-IQHxEYv6l8ORoX+a3Szox9tS2fyBk0tpK+Q1AsWohX0=";
+  vendorHash = "sha256-rq+qfUiR8WJRyoLH/UQVKAorDmrbhHfNYRz6bL4uub4=";
 
   nativeBuildInputs = [ makeWrapper ];
   postFixup = ''
