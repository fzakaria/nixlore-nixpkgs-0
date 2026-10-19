From: "Jonas Dedden" <jonas.dedden@blackforestlabs.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: 1.2.98.301 -> 1.3.5.3058 on darwin
Date: Mon, 19 Oct 2026 13:12:12 +0000
Message-ID: <575992.patch.ecd2f32a6410@nixpkgs.nixlore.dev>
In-Reply-To: <575992@nixpkgs.nixlore.dev>
References: <575992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575992/commits/ecd2f32a6410583fa508d43b4aeb051e454c3af1
X-GitHub-Login: jonasdedden-bfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sp/spotify/darwin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index 232908720a79..6ffe43e4e877 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -11,14 +11,14 @@
 stdenv.mkDerivation {
   inherit pname;
 
-  version = "1.2.98.301";
+  version = "1.3.5.3058";
 
   # WARNING: This Wayback Machine URL redirects to the closest timestamp.
   # Future maintainers must manually check the timestamp exists and exactly matches at:
   # https://web.archive.org/web/*/https://download.scdn.co/SpotifyARM64.dmg
   src = fetchurl {
-    url = "https://web.archive.org/web/20260829115632/https://download.scdn.co/SpotifyARM64.dmg";
-    hash = "sha256-iFLqFQXKPkeCHfzB6hshbZDWjumKN2u4Bj7lvl8waUY=";
+    url = "https://web.archive.org/web/20261016020434/https://download.scdn.co/SpotifyARM64.dmg";
+    hash = "sha256-27fDkGdfwDIhRsgfJjp5yUgkSqou8K/h4PSvdtphDL0=";
   };
 
   nativeBuildInputs = [ undmg ];
