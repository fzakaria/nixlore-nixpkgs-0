From: "indium114" <156162907+indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mindustry: 160.6 -> 160.7
Date: Thu, 08 Oct 2026 16:30:56 +0000
Message-ID: <571795.patch.4d047387de1b@nixpkgs.nixlore.dev>
In-Reply-To: <571795@nixpkgs.nixlore.dev>
References: <571795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571795/commits/4d047387de1bdab73ad1213375df825812eb6ebd
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index 8aa0c6032f74..00c0e76d9069 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -38,7 +38,7 @@
 
 let
   pname = "mindustry";
-  version = "160.6";
+  version = "160.7";
   buildVersion = makeBuildVersion version;
 
   jdk = jdk17;
@@ -48,7 +48,7 @@ let
     owner = "Anuken";
     repo = "Mindustry";
     tag = "v${version}";
-    hash = "sha256-B3pZQiaDJ4GSTsFCeCu/ENYfIxSWyyR+J/UHuKItXYI=";
+    hash = "sha256-b6zbdd8/MD5WzGTQ2LPMnZ09H/cVAsxksKwjTuPm8NE=";
   };
   Arc = fetchFromGitHub {
     name = "Arc-source";
