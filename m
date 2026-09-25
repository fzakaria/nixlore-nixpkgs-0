From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] tmate-ssh-server: fix homepage
Date: Fri, 25 Sep 2026 22:34:03 +0000
Message-ID: <566989.patch.fe1b373bbf57@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/fe1b373bbf57b29ffb1bfa411dccab4b643b16f5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmate-ssh-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tm/tmate-ssh-server/package.nix b/pkgs/by-name/tm/tmate-ssh-server/package.nix
index 02bf6c785064..8458ab951fdc 100644
--- a/pkgs/by-name/tm/tmate-ssh-server/package.nix
+++ b/pkgs/by-name/tm/tmate-ssh-server/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation {
   passthru.tests.tmate-ssh-server = nixosTests.tmate-ssh-server;
 
   meta = {
-    homepage = "https://tmate.io/";
+    homepage = "https://github.com/tmate-io/tmate-ssh-server";
     description = "tmate SSH Server";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
