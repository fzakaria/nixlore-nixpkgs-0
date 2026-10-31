From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] soapyremote: use modern src attribute hash
Date: Sat, 31 Oct 2026 12:31:45 +0000
Message-ID: <581390.patch.5762556c76a1@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/5762556c76a1f451107a14faafb8010e3629f0ae
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyremote/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/soapyremote/package.nix b/pkgs/by-name/so/soapyremote/package.nix
index 881c9c3232bf..75c56d2a57bb 100644
--- a/pkgs/by-name/so/soapyremote/package.nix
+++ b/pkgs/by-name/so/soapyremote/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pothosware";
     repo = "SoapyRemote";
     rev = "54caa5b2af348906607c5516a112057650d0873d";
-    sha256 = "sha256-uekElbcbX2P5TEufWEoP6tgUM/4vxgSQZu8qaBCSo18=";
+    hash = "sha256-uekElbcbX2P5TEufWEoP6tgUM/4vxgSQZu8qaBCSo18=";
   };
 
   patches = [
