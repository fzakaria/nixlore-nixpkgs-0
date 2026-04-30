From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/53] dhcpdump: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:32 +0000
Message-ID: <514908.patch.d1fdc43b500e@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/d1fdc43b500e6695f8b70fb872eccb0a86e89abd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dh/dhcpdump/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dh/dhcpdump/package.nix b/pkgs/by-name/dh/dhcpdump/package.nix
index c5fd112f906a..a7f5b6a13c79 100644
--- a/pkgs/by-name/dh/dhcpdump/package.nix
+++ b/pkgs/by-name/dh/dhcpdump/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.10";
 
   src = fetchFromGitHub {
-    owner = "bbonev";
+    owner = "dhcpdump-org";
     repo = "dhcpdump";
     tag = "v${finalAttrs.version}";
     hash = "sha256-EtCwtRvAvZdfW/6MjHEXJTHoD/OknJeZJ7q0qb+CzeE=";
@@ -40,8 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Tool for visualization of DHCP packets as recorded and output by tcpdump to analyze DHCP server responses";
-    homepage = "https://github.com/bbonev/dhcpdump";
-    changelog = "https://github.com/bbonev/dhcpdump/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/dhcpdump-org/dhcpdump";
+    changelog = "https://github.com/dhcpdump-org/dhcpdump/releases/tag/v${finalAttrs.version}";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ nickcao ];
     license = lib.licenses.bsd2;
