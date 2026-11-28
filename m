From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] shattered-pixel-dungeon: 4.0.2 -> 4.0.3
Date: Sat, 28 Nov 2026 22:40:00 +0000
Message-ID: <594760.patch.5ce3599060e0@nixpkgs.nixlore.dev>
In-Reply-To: <594760@nixpkgs.nixlore.dev>
References: <594760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594760/commits/5ce3599060e0f51acda2578df5a4eab02b9ca42c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../sh/shattered-pixel-dungeon/deps.json      | 40 +++++++++----------
 .../sh/shattered-pixel-dungeon/package.nix    |  4 +-
 2 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/deps.json b/pkgs/by-name/sh/shattered-pixel-dungeon/deps.json
index 7c7f6cd5a330..43954836fcf9 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/deps.json
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/deps.json
@@ -19,37 +19,37 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "com/badlogicgames/gdx#gdx-backend-lwjgl3/1.14.0": {
-   "jar": "sha256-3pV68nyhyv+3eO2hqNMbmDXcc/AEcB0WduyjOWMHICA=",
-   "module": "sha256-GJYW7PSrxbXLJMt1Xwc+IsogkUv4ojCdFdJ/fnpoyOU=",
-   "pom": "sha256-S+xaAWtXxkg0Rruzr4XV0V9f4gedhSpnTcVLMOWd9pY="
+  "com/badlogicgames/gdx#gdx-backend-lwjgl3/1.14.2": {
+   "jar": "sha256-hqBGZVIXiCNyOBsoVyjhSxfiAgq7xjvwGYR7brIc9Wo=",
+   "module": "sha256-c+xsjgrYLh70G+4iGK0FRfYlxVYw8DEZ/TMulL7ZvUA=",
+   "pom": "sha256-ixiNa2dIqx0g9Mmn7fKK9xnSsOUGi9KdHj2hphiWJjo="
   },
-  "com/badlogicgames/gdx#gdx-freetype-platform/1.14.0": {
-   "pom": "sha256-qQmd0nb4AW2O5i/+TUneaeGohmjS2crXrGc7PvSbKM0="
+  "com/badlogicgames/gdx#gdx-freetype-platform/1.14.2": {
+   "pom": "sha256-0EPtX4YpJmFOFUTk+U3YdQbC0dy7kluIInKNDh+ALR8="
   },
-  "com/badlogicgames/gdx#gdx-freetype-platform/1.14.0/natives-desktop": {
-   "jar": "sha256-SFwrJdkZBLlBQ0Bm+BAgBpJHMMLCONBIcq5goC63Ofc="
+  "com/badlogicgames/gdx#gdx-freetype-platform/1.14.2/natives-desktop": {
+   "jar": "sha256-kxY9sCpBY4tJsOJ8G+a87/xLtB0b/X8aUDg5ngE6/sg="
   },
-  "com/badlogicgames/gdx#gdx-freetype/1.14.0": {
-   "jar": "sha256-Pr/nUymeEYNLyIzzxMDCzIucJDWsA+VgsKh2QlZYK7Q=",
-   "module": "sha256-fUf8X7lgc5I5ddUqrgMuACcJ144JKU/wOK6K3R7W44A=",
-   "pom": "sha256-Rtq9qlQ6ZRDgUGOMNmphRdkGkbIaBiEf+rSbICMyQiw="
+  "com/badlogicgames/gdx#gdx-freetype/1.14.2": {
+   "jar": "sha256-sEb6WcriUnwY8LMIsxfV8ehVY6kYMt+2lGKhErAVbRE=",
+   "module": "sha256-+ExYrUao3nXhED8+lH2ob1uJeAhcSs7ObzICLlF0Tac=",
+   "pom": "sha256-fwT4kszhUsO2FrR680s7wXaZvZS6QCNd7O3vRnkamjw="
   },
   "com/badlogicgames/gdx#gdx-jnigen-loader/2.5.2": {
    "jar": "sha256-34HyPP1nhcUtNeEI7qo5MPVZ1NJ3CmEC51ynv6b58no=",
    "module": "sha256-jwtii5G9Ez24XxUuFZMprPf0tmeDvR32AcNZfcJRIiQ=",
    "pom": "sha256-i0dgu2bbPz+ZuEBj7z6ZDWOhzZx81XSlatf07kvRdoc="
   },
-  "com/badlogicgames/gdx#gdx-platform/1.14.0": {
-   "pom": "sha256-2Ps74A82eRr6thqFkeVCr7qkkQEHoFdUnMlwBu2NoRs="
+  "com/badlogicgames/gdx#gdx-platform/1.14.2": {
+   "pom": "sha256-BDXFm8ZMLEABFX7vQG2mv8uoQRVcC4dUnGZZWZWdbGs="
   },
-  "com/badlogicgames/gdx#gdx-platform/1.14.0/natives-desktop": {
-   "jar": "sha256-qKjJzM9endUYJWs8315raJpdaWoU4EYK9bDLxR218vE="
+  "com/badlogicgames/gdx#gdx-platform/1.14.2/natives-desktop": {
+   "jar": "sha256-9IR5gdJ8ZSSjD1ZlA27IwR9IyO2nYQu2P3Qt6V/+GXA="
   },
-  "com/badlogicgames/gdx#gdx/1.14.0": {
-   "jar": "sha256-owWJXpFfxfWUg95dOZokoMpi/hFQFf/oIQw249ZPgSY=",
-   "module": "sha256-xJCoyufsdrraEiLaEyJl5fqyyyzc3q51IXrIhkmUWyU=",
-   "pom": "sha256-CiUFNinRwfRgZMN7orOC0MRmQstKTssVF3jbNXEKmgw="
+  "com/badlogicgames/gdx#gdx/1.14.2": {
+   "jar": "sha256-qDVxC7E1wsaHcjuUdNViD4FYr5CpbgfOSS9hadfu6Mw=",
+   "module": "sha256-7ZKQkmWEPQejYNAiX6K2RTPbP+iNAdo9C79BW3wg5rs=",
+   "pom": "sha256-wJxlxFGjaAsE24B1lEY2U1scy0wxiUHoIzhmsoKvFfA="
   },
   "com/badlogicgames/gdx-controllers#gdx-controllers-core/2.2.4": {
    "jar": "sha256-BNpnYnsaNkbvjyFMkdKWdCp8BVl9vCFnqqsJy9zHdHA=",
diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
index 1b6bf0f252b1..3f96d219c94c 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
@@ -6,13 +6,13 @@
 
 callPackage ./generic.nix rec {
   pname = "shattered-pixel-dungeon";
-  version = "4.0.2";
+  version = "4.0.3";
 
   src = fetchFromGitHub {
     owner = "00-Evan";
     repo = "shattered-pixel-dungeon";
     tag = "v${version}";
-    hash = "sha256-zikKyniUgLisM2HeWddHqhhA9t8jlVQiaV0RS7wlVkM=";
+    hash = "sha256-KhLlXuS2NSNB5sZYbmLJ3LHVdAnpHysXxsSPOwf9KGw=";
   };
 
   patches = [ ];
