From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] discord-development: 0.0.89 -> 0.0.92
Date: Fri, 21 Nov 2025 12:41:01 +0000
Message-ID: <463736.patch.0f453163734d@nixpkgs.nixlore.dev>
In-Reply-To: <463736@nixpkgs.nixlore.dev>
References: <463736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463736/commits/0f453163734dbc1072a1bbcef780685691e6521a
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 95020917f6b4..56824c642ca4 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -51,11 +51,11 @@ let
         self = discord-canary;
       };
       discord-development = rec {
-        version = "0.0.89";
+        version = "0.0.92";
 
         src = fetchurl {
           url = "https://development.dl2.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
-          hash = "sha256-ZMsBR0LAISrM3dib8fehW/eZGkwSCinQF60jJG76O7M=";
+          hash = "sha256-oG50YrXQUCnbn+rO0EeRjixeqvXYBdnyqdomdPfxfos=";
         };
 
         branch = "development";
