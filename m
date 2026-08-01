From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papirus-icon-theme: 20250501 -> 20260801
Date: Sat, 01 Aug 2026 15:35:01 +0000
Message-ID: <548112.patch.68561ed49cb8@nixpkgs.nixlore.dev>
In-Reply-To: <548112@nixpkgs.nixlore.dev>
References: <548112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548112/commits/68561ed49cb832d367d7aebc96f213940fa18704
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papirus-icon-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/papirus-icon-theme/package.nix b/pkgs/by-name/pa/papirus-icon-theme/package.nix
index dee8528770f7..6b2dc4b07e44 100644
--- a/pkgs/by-name/pa/papirus-icon-theme/package.nix
+++ b/pkgs/by-name/pa/papirus-icon-theme/package.nix
@@ -12,13 +12,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "papirus-icon-theme";
-  version = "20250501";
+  version = "20260801";
 
   src = fetchFromGitHub {
     owner = "PapirusDevelopmentTeam";
     repo = "papirus-icon-theme";
     tag = finalAttrs.version;
-    hash = "sha256-KbUjHmNzaj7XKj+MOsPM6zh2JI+HfwuXvItUVAZAClk=";
+    hash = "sha256-ZmZefBzwtHVV49BUWgHihSnwGQbKFek3+HpUjjXJ36c=";
   };
 
   nativeBuildInputs = [
