From: "Allen Liao" <wcliaw610@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] maintainerr: add kiriwalawren as maintainer
Date: Sun, 06 Dec 2026 21:13:31 +0000
Message-ID: <598460.patch.77e96a8640bb@nixpkgs.nixlore.dev>
In-Reply-To: <598460@nixpkgs.nixlore.dev>
References: <598460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598460/commits/77e96a8640bb9c9120fd5b3441060865d6f87be4
X-GitHub-Login: allen-liaoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/maintainerr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/maintainerr.nix b/nixos/modules/services/misc/maintainerr.nix
index f4f498b9f8b3..215dfc3ed08a 100644
--- a/nixos/modules/services/misc/maintainerr.nix
+++ b/nixos/modules/services/misc/maintainerr.nix
@@ -196,5 +196,6 @@ in
 
   meta.maintainers = with lib.maintainers; [
     allen-liaoo
+    kiriwalawren
   ];
 }
