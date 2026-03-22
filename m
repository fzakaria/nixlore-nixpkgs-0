From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mill: 1.1.2 -> 1.1.3-8-524103
Date: Sun, 22 Mar 2026 17:39:19 +0000
Message-ID: <502255.patch.7c0c7c1b285d@nixpkgs.nixlore.dev>
In-Reply-To: <502255@nixpkgs.nixlore.dev>
References: <502255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502255/commits/7c0c7c1b285d593d4a350f8f7f17526199e4680f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mill/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index 3f95a76c87fd..8f7a454df8c1 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -26,16 +26,16 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "mill";
-  version = "1.1.2";
+  version = "1.1.3-8-524103";
 
   src = fetchurl {
     url = "https://repo1.maven.org/maven2/com/lihaoyi/mill-dist-${suffix}/${version}/mill-dist-${suffix}-${version}.exe";
     sha256 =
       {
-        aarch64-darwin = "sha256-UiooqMbxceUepk4uJV8ZSL1o4VLeTZgWs3URQFXFmQs=";
-        x86_64-darwin = "sha256-EvIH0GHrdFtE5m6WqHAu7XDJn/8rElpmSxLrdCx5CKY=";
-        aarch64-linux = "sha256-Az/NCaFVrKANJvgIHx9QlW/fPyFVc4XiJ6BZr4ahfxk=";
-        x86_64-linux = "sha256-YhygFs8+ffOgoOSpggrYQ+xS19q8koYbN9UnozlLTPY=";
+        aarch64-darwin = "sha256-fs7f/zO9S2owFQQgRyFLqjdklyLCoRHUHOQhm1Zw4v8=";
+        x86_64-darwin = "sha256-pLXGd3BMN0lan+TRq7UCQHvGXJklbiCGTgJzPbwU6wU=";
+        aarch64-linux = "sha256-40HRk4d3soDGZv+y/d9I3EmaZ8lsQ7Lj1oLFtJAhoKw=";
+        x86_64-linux = "sha256-B6My+zPO5vr9MvHp1UFE/gJm/YsYThHMoZFJwzMctAo=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
