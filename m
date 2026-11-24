From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] janus-gateway: 1.4.3 -> 1.4.5
Date: Tue, 24 Nov 2026 13:02:42 +0000
Message-ID: <592558.patch.7fbc3786cda9@nixpkgs.nixlore.dev>
In-Reply-To: <592558@nixpkgs.nixlore.dev>
References: <592558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592558/commits/7fbc3786cda9930ecffb7cb0e9af99e066a07f5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/janus-gateway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/janus-gateway/package.nix b/pkgs/by-name/ja/janus-gateway/package.nix
index 65fd2ca80e39..bbc801caa1ea 100644
--- a/pkgs/by-name/ja/janus-gateway/package.nix
+++ b/pkgs/by-name/ja/janus-gateway/package.nix
@@ -34,13 +34,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "janus-gateway";
-  version = "1.4.3";
+  version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "meetecho";
     repo = "janus-gateway";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-P6+j9w5jqWJvnvjc2pNb1m8cU9SFj70AQI01qEctYrg=";
+    sha256 = "sha256-nvIRShmRTp6sE5lr8jeqc72QdX/Z5KUI70aTUJ0hbFY=";
   };
 
   nativeBuildInputs = [
