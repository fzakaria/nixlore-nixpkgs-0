From: "Fenhl" <fenhl@fenhl.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mpd: add player permission setting
Date: Fri, 30 Jan 2026 00:19:23 +0000
Message-ID: <485184.patch.c24f637cdf31@nixpkgs.nixlore.dev>
In-Reply-To: <485184@nixpkgs.nixlore.dev>
References: <485184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485184/commits/c24f637cdf31fb09a054f1df0899e5b6c867a01d
X-GitHub-Login: fenhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 909f78d9a04e..5def496a2faf 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -293,6 +293,7 @@ in
                   perms = [
                     "read"
                     "add"
+                    "player"
                     "control"
                     "admin"
                   ];
@@ -322,6 +323,7 @@ in
             permissions = [
               "read"
               "add"
+              "player"
               "control"
               "admin"
             ];
