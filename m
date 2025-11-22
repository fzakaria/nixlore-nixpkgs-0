From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] music-assistant: relax podcastparser
Date: Sat, 22 Nov 2025 23:17:52 +0000
Message-ID: <464132.patch.652a5fbe2755@nixpkgs.nixlore.dev>
In-Reply-To: <464132@nixpkgs.nixlore.dev>
References: <464132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464132/commits/652a5fbe275513f0281b220e4cafd2eb6d0109a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 065f6ee4c0a6..396bd10622cb 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -93,6 +93,7 @@ python.pkgs.buildPythonApplication rec {
     "mashumaro"
     "orjson"
     "pillow"
+    "podcastparser"
     "xmltodict"
     "zeroconf"
   ];
