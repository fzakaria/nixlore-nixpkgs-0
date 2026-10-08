From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kde-pim: also install akonadi-import-wizard
Date: Thu, 08 Oct 2026 08:32:36 +0000
Message-ID: <571651.patch.6518e56c291f@nixpkgs.nixlore.dev>
In-Reply-To: <571651@nixpkgs.nixlore.dev>
References: <571651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571651/commits/6518e56c291f804ac3afbe4685b6ac7c22df4678
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/kde-pim.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/kde-pim.nix b/nixos/modules/programs/kde-pim.nix
index 022d263471b7..4699baac96ac 100644
--- a/nixos/modules/programs/kde-pim.nix
+++ b/nixos/modules/programs/kde-pim.nix
@@ -22,6 +22,7 @@ in
       [
         # core packages
         akonadi
+        akonadi-import-wizard
         kdepim-runtime
       ]
       ++ lib.optionals cfg.kmail [
