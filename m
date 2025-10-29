From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system76-wallpapers: 0-unstable-2024-04-26 -> 0-unstable-2025-10-27
Date: Wed, 29 Oct 2025 11:43:45 +0000
Message-ID: <456707.patch.37deea41faba@nixpkgs.nixlore.dev>
In-Reply-To: <456707@nixpkgs.nixlore.dev>
References: <456707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456707/commits/37deea41fabaa03e60e02b2601a1604de7c650fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system76-wallpapers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/system76-wallpapers/package.nix b/pkgs/by-name/sy/system76-wallpapers/package.nix
index f318bb351622..2820a2156ee6 100644
--- a/pkgs/by-name/sy/system76-wallpapers/package.nix
+++ b/pkgs/by-name/sy/system76-wallpapers/package.nix
@@ -8,15 +8,15 @@
 
 stdenvNoCC.mkDerivation {
   pname = "system76-wallpapers";
-  version = "0-unstable-2024-04-26";
+  version = "0-unstable-2025-10-27";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "system76-wallpapers";
-    rev = "ff1e25c79d10c699dfb695374d5ae7b3f8031b2b";
+    rev = "c9a5b3943e7fdab96e1cbbdbca1a7ebca371fc3c";
     forceFetchGit = true;
     fetchLFS = true;
-    hash = "sha256-5rddxbi/hRPy93DqswG54HzWK33Y5TteGB8SKjLXJZk=";
+    hash = "sha256-2M6cFuQMjG0edhZIuxw0LLLoau6Np9igVG22bhBUE3Y=";
   };
 
   prePatch = ''
