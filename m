From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] venera: update src.hash
Date: Thu, 04 Sep 2025 00:01:01 +0000
Message-ID: <440018.patch.f90999e53c5c@nixpkgs.nixlore.dev>
In-Reply-To: <440018@nixpkgs.nixlore.dev>
References: <440018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440018/commits/f90999e53c5c58e109c6c339afd0272511d1ce52
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/venera/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/venera/package.nix b/pkgs/by-name/ve/venera/package.nix
index a297044de68d..10e8965e0610 100644
--- a/pkgs/by-name/ve/venera/package.nix
+++ b/pkgs/by-name/ve/venera/package.nix
@@ -18,7 +18,7 @@ let
     owner = "venera-app";
     repo = "venera";
     tag = "v${version}";
-    hash = "sha256-5TO68+h49l0KCT99rZ+iXzgZiT7H0H0XeRWjSbrc9yM=";
+    hash = "sha256-LhPtoMD7IjxbTFTSzP+vtflDUixUoN9eqE1AQyWhJzg=";
   };
 in
 flutter335.buildFlutterApplication {
