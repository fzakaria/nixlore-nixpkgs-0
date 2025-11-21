From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] discord-canary: 0.0.761 -> 0.0.811
Date: Fri, 21 Nov 2025 12:41:00 +0000
Message-ID: <463736.patch.73ba1b7d50cc@nixpkgs.nixlore.dev>
In-Reply-To: <463736@nixpkgs.nixlore.dev>
References: <463736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463736/commits/73ba1b7d50cc33b10986383a99acd34b24d2796f
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index a48bfa0cdc23..95020917f6b4 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -38,11 +38,11 @@ let
         self = discord-ptb;
       };
       discord-canary = rec {
-        version = "0.0.761";
+        version = "0.0.811";
 
         src = fetchurl {
           url = "https://canary.dl2.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
-          hash = "sha256-L3MIcrz/xj8zOb2QVXBrBCHGt4BdHhjwKpPZ4iClQYQ=";
+          hash = "sha256-kg0o5KyBohmnk/czUQLVsA1GV2P6DUQLy0KhMaj80Sk=";
         };
 
         branch = "canary";
