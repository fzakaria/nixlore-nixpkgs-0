From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulseaudio: add nixosTests.pulseaudio-tcp to tests
Date: Sun, 07 Dec 2025 11:35:50 +0000
Message-ID: <468655.patch.c58b226d4e87@nixpkgs.nixlore.dev>
In-Reply-To: <468655@nixpkgs.nixlore.dev>
References: <468655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468655/commits/c58b226d4e8754660ae3b6614c17e85c4d32d1fb
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index f9bd9f94c3cf..be909083a0eb 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -276,7 +276,7 @@ stdenv.mkDerivation rec {
     '';
 
   passthru.tests = {
-    inherit (nixosTests) pulseaudio;
+    inherit (nixosTests) pulseaudio pulseaudio-tcp;
   };
 
   meta = {
