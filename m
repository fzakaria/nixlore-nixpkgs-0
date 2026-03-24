From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/radicle: add defelo as maintainer
Date: Tue, 24 Mar 2026 09:43:59 +0000
Message-ID: <502983.patch.64fb8b8c88c0@nixpkgs.nixlore.dev>
In-Reply-To: <502983@nixpkgs.nixlore.dev>
References: <502983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502983/commits/64fb8b8c88c0ef5700fa62de8ee18bf4325bd80e
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/radicle.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index feb5eb1d7bb4..ed404dbf4bf9 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -438,6 +438,7 @@ in
   );
 
   meta.maintainers = with lib.maintainers; [
+    defelo
     julm
     lorenzleutgeb
   ];
