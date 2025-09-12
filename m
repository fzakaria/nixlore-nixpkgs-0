From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] pkgs/top-level/metrics.nix: use the latest Nix version, just like CI
Date: Fri, 12 Sep 2025 21:11:08 +0000
Message-ID: <442477.patch.4973d53405fa@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/4973d53405faece1e5394cc9616fca610641d117
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/metrics.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index e8ace0e84806..26ef31c4a1d8 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation {
   ];
 
   nativeBuildInputs = map lib.getBin [
-    pkgs.nix
+    pkgs.nixVersions.latest
     pkgs.time
     pkgs.jq
   ];
