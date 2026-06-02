From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg-server: 21.1.22 -> 21.1.23
Date: Tue, 02 Jun 2026 04:12:18 +0000
Message-ID: <526968.patch.19cf2b1b0210@nixpkgs.nixlore.dev>
In-Reply-To: <526968@nixpkgs.nixlore.dev>
References: <526968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526968/commits/19cf2b1b02100ce6e58adca131106297aab694ad
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://lists.x.org/archives/xorg-announce/2026-June/003703.html
advisory: https://lists.x.org/archives/xorg-announce/2026-June/003702.html

Not-cherry-picked-because: package moved to by-name on unstable
---
 pkgs/servers/x11/xorg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 8e99c0208886..7790843c2fb3 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -3051,11 +3051,11 @@ self: with self; {
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "xorg-server";
-      version = "21.1.22";
+      version = "21.1.23";
       builder = ./builder.sh;
       src = fetchurl {
-        url = "mirror://xorg/individual/xserver/xorg-server-21.1.22.tar.xz";
-        sha256 = "sha256-GiQsiRfEm6KczB9gIWE9iiuYBd0NJxpmrp0J9LC7BrM=";
+        url = "mirror://xorg/individual/xserver/xorg-server-21.1.23.tar.xz";
+        sha256 = "sha256-45gy5WF9ra8HL9+fDhnl0uHCoTYHrCgLrBq6n4/hRjQ=";
       };
       hardeningDisable = [
         "bindnow"
