From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] soapyaudio: use modern src attributes
Date: Sat, 31 Oct 2026 12:31:25 +0000
Message-ID: <581390.patch.2a122964405a@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/2a122964405a9a6d904284f049fb80dcc0a49219
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyaudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soapyaudio/package.nix b/pkgs/by-name/so/soapyaudio/package.nix
index 65e89a9f72ee..b4d7ae28b582 100644
--- a/pkgs/by-name/so/soapyaudio/package.nix
+++ b/pkgs/by-name/so/soapyaudio/package.nix
@@ -21,8 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyAudio";
-    rev = "soapy-audio-${finalAttrs.version}";
-    sha256 = "0minlsc1lvmqm20vn5hb4im7pz8qwklfy7sbr2xr73xkrbqdahc0";
+    tag = "soapy-audio-${finalAttrs.version}";
+    hash = "0minlsc1lvmqm20vn5hb4im7pz8qwklfy7sbr2xr73xkrbqdahc0";
   };
 
   strictDeps = true;
