From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/systems: remove old isCompatible
Date: Mon, 27 Apr 2026 02:01:20 +0000
Message-ID: <513844.patch.590d99ed5f9e@nixpkgs.nixlore.dev>
In-Reply-To: <513844@nixpkgs.nixlore.dev>
References: <513844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513844/commits/590d99ed5f9e0a7250f7fd684542bd8c7f89a626
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index f60ece0c8f5c..eb99498b896a 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -109,9 +109,6 @@ let
               )
           );
 
-        isCompatible =
-          _:
-          throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
         # Derived meta-data
         useLLVM = final.isFreeBSD || final.isOpenBSD;
 
