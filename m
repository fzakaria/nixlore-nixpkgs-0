From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/76] pixieditor: disable darwin
Date: Thu, 27 Aug 2026 19:20:19 +0000
Message-ID: <557137.patch.a849f8cc82d1@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/a849f8cc82d11e086a6b34ff2cb01199cd784d69
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixieditor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 2634881374ff..4c6f455b3dd0 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -184,5 +184,7 @@ buildDotnetModule (finalAttrs: {
       "aarch64-linux"
       "aarch64-darwin"
     ];
+    # Temporary disable until the missing DeviceId.Mac missing dependecy get's solved
+    badPlatforms = [ "aarch64-darwin" ];
   };
 })
