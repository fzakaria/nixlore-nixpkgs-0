From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/radicle: add defelo as maintainer
Date: Tue, 24 Mar 2026 09:44:00 +0000
Message-ID: <502983.patch.392642c7db3b@nixpkgs.nixlore.dev>
In-Reply-To: <502983@nixpkgs.nixlore.dev>
References: <502983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502983/commits/392642c7db3b99a0754028297f4a523410bdfbfc
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/radicle.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
index efbc1325673f..cfc1ddc0c2e6 100644
--- a/nixos/tests/radicle.nix
+++ b/nixos/tests/radicle.nix
@@ -65,6 +65,7 @@ in
 
   meta = with pkgs.lib.maintainers; {
     maintainers = [
+      defelo
       julm
       lorenzleutgeb
     ];
