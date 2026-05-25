From: "Dustin Krysak" <dustin@bashfulrobot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insomnia: 12.2.0 -> 12.6.0
Date: Mon, 25 May 2026 17:36:21 +0000
Message-ID: <524112.patch.94d7eb54a1cf@nixpkgs.nixlore.dev>
In-Reply-To: <524112@nixpkgs.nixlore.dev>
References: <524112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524112/commits/94d7eb54a1cf37a4fc0ab087fdb6815fbbfdf2d5
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/Kong/insomnia/releases/tag/core@12.6.0
---
 pkgs/by-name/in/insomnia/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/insomnia/package.nix b/pkgs/by-name/in/insomnia/package.nix
index ae533545be65..7514a0478544 100644
--- a/pkgs/by-name/in/insomnia/package.nix
+++ b/pkgs/by-name/in/insomnia/package.nix
@@ -7,22 +7,22 @@
 }:
 let
   pname = "insomnia";
-  version = "12.2.0";
+  version = "12.6.0";
 
   src =
     fetchurl
       {
         aarch64-darwin = {
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
-          hash = "sha256-ISQVIhR5TWY/Xk6sXeL89/srxppqBS7wdoRINwuoQqg=";
+          hash = "sha256-qSKlQoLwY9qCd1gmOJwFx1H3TjJZqfabjqor8lJTH+8=";
         };
         x86_64-darwin = {
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
-          hash = "sha256-ISQVIhR5TWY/Xk6sXeL89/srxppqBS7wdoRINwuoQqg=";
+          hash = "sha256-qSKlQoLwY9qCd1gmOJwFx1H3TjJZqfabjqor8lJTH+8=";
         };
         x86_64-linux = {
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.AppImage";
-          hash = "sha256-/0fJmbXhjrcVVSFvxd847mSKrzrZRK3Sqi6rjyaBOUw=";
+          hash = "sha256-v+Yq8Ufmg8fE/QHIDK8NPD+gNA6jWy+wrP0nrvo2Ur4=";
         };
       }
       .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
