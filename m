From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] discord: 0.0.111 -> 0.0.115
Date: Fri, 21 Nov 2025 12:40:58 +0000
Message-ID: <463736.patch.f9b8078f4632@nixpkgs.nixlore.dev>
In-Reply-To: <463736@nixpkgs.nixlore.dev>
References: <463736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463736/commits/f9b8078f4632cc3cb6c22c1240901b1f85ac473e
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 70a8321d6149..e3d739739826 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -12,11 +12,11 @@ let
   variants = rec {
     x86_64-linux = {
       discord = rec {
-        version = "0.0.111";
+        version = "0.0.115";
 
         src = fetchurl {
           url = "https://stable.dl2.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
-          hash = "sha256-o4U6i223Agtbt1N9v0GO/Ivx68OQcX/N3mHXUX2gruA=";
+          hash = "sha256-DXGlo9qdmJTqm6ResvspauQ0awIFSuYalcpVXEfTxK4=";
         };
 
         branch = "stable";
